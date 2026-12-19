#Requires -Version 5.1
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
<#
    Descarregador de vídeos per a Windows 11
    -----------------------------------------
    - Enganxa URL (una per fila) de YouTube o de qualsevol web compatible amb yt-dlp.
    - Per a cada fila: vídeo (màxima qualitat, MP4) i/o àudio (MP3).
    - Carpeta per fila o general; si queda buida es guarda a Descàrregues.
    - Comprova i instal·la yoinks (https://github.com/pablostanley/yoinks) i les seves
      dependències: Node.js >= 18, npm, yt-dlp i ffmpeg.

    Inicia'l amb "Iniciar-Descarregador.bat" (evita el bloqueig de la política d'execució).
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

# ======================================================================
#  Estat compartit entre la interfície i els fils de treball (runspaces)
# ======================================================================
$sync = [hashtable]::Synchronized(@{
    Queue  = New-Object 'System.Collections.Concurrent.ConcurrentQueue[object]'
    Cancel = $false
    Proc   = $null
    YtDlp  = $null
    Ffmpeg = $null
    Node   = $null
    TitleQueue = New-Object 'System.Collections.Concurrent.ConcurrentQueue[object]'
    TitleProc  = $null
    Closing    = $false
})

# ======================================================================
#  FIL 1: comprovació i instal·lació de dependències
# ======================================================================
$setupScript = {
    param($sync)
    $ErrorActionPreference = 'Stop'
    $ProgressPreference    = 'SilentlyContinue'   # Invoke-WebRequest és molt més ràpid sense barra
    # PowerShell 5.1 pot intentar TLS 1.0 i GitHub/nodejs.org el rebutgen
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    function Log([string]$t) { $sync.Queue.Enqueue(@{ T = 'log'; Text = $t }) }

    # Després d'instal·lar programes, el PATH d'aquest procés no s'actualitza sol.
    function Update-PathFromRegistry {
        $m = [Environment]::GetEnvironmentVariable('Path', 'Machine')
        $u = [Environment]::GetEnvironmentVariable('Path', 'User')
        $env:Path = "$m;$u"
    }

    # Executa un programa i envia la sortida al registre. Llegeix stderr de manera
    # asíncrona per evitar bloquejos si el programa escriu molt pels dos canals.
    function Invoke-Logged([string]$file, [string]$arguments) {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $file
        $psi.Arguments = $arguments
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $true
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        $p = [System.Diagnostics.Process]::Start($psi)
        $errTask = $p.StandardError.ReadToEndAsync()
        while ($null -ne ($line = $p.StandardOutput.ReadLine())) {
            if ($line.Trim()) { Log "    $line" }
        }
        $p.WaitForExit()
        $err = $errTask.Result
        foreach ($l in ($err -split "`r?`n")) { if ($l.Trim()) { Log "    $l" } }
        return [pscustomobject]@{ Code = $p.ExitCode; Err = $err }
    }

    function Get-NodeExe {
        $c = Get-Command node.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($c) { return $c.Source }
        foreach ($p in @("$env:ProgramFiles\nodejs\node.exe",
                         "${env:ProgramFiles(x86)}\nodejs\node.exe",
                         "$env:LOCALAPPDATA\Programs\nodejs\node.exe")) {
            if (Test-Path $p) {
                $env:Path = (Split-Path $p) + ";$env:Path"   # instal·lat però fora del PATH
                return $p
            }
        }
        return $null
    }

    function Get-NodeMajor([string]$exe) {
        try {
            $v = & $exe --version 2>$null
            if ("$v" -match '^v(\d+)') { return [int]$Matches[1] }
        } catch {}
        return 0
    }

    function Install-Node {
        $winget = Get-Command winget.exe -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($winget) {
            Log "  Instal·lant Node.js LTS amb winget (accepta l'avís de Windows si apareix)..."
            $r = Invoke-Logged $winget.Source 'install --id OpenJS.NodeJS.LTS -e --silent --accept-package-agreements --accept-source-agreements'
            Update-PathFromRegistry
            $n = Get-NodeExe
            if ($n -and (Get-NodeMajor $n) -ge 18) { return }
            Log "  winget no ho ha aconseguit (codi $($r.Code)). Provo amb l'instal·lador oficial..."
        } else {
            Log "  winget no està disponible. Faig servir l'instal·lador oficial de nodejs.org..."
        }
        $arch = 'x64'
        if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { $arch = 'arm64' }
        $idx = Invoke-RestMethod 'https://nodejs.org/dist/index.json'
        $lts = $idx | Where-Object { $_.lts } | Select-Object -First 1
        $msiName = "node-$($lts.version)-$arch.msi"
        $msi = Join-Path $env:TEMP $msiName
        Log "  Baixant $msiName..."
        Invoke-WebRequest "https://nodejs.org/dist/$($lts.version)/$msiName" -OutFile $msi -UseBasicParsing
        Log "  Executant l'instal·lador (cal acceptar l'avís d'administrador)..."
        $p = Start-Process msiexec.exe -ArgumentList "/i `"$msi`" /passive /norestart" -Verb RunAs -Wait -PassThru
        if ($p.ExitCode -ne 0 -and $p.ExitCode -ne 3010) {
            throw "L'instal·lador de Node.js ha acabat amb el codi $($p.ExitCode)."
        }
        Update-PathFromRegistry
    }

    # Error típic: "npm.ps1 no se puede cargar porque la ejecución de scripts está
    # deshabilitada en este sistema". Aquesta app no en depèn (crida npm.cmd), però
    # ho arreglem per a l'usuari actual perquè npm també funcioni a PowerShell.
    function Repair-ExecutionPolicy {
        try {
            $cu = "$(Get-ExecutionPolicy -Scope CurrentUser)"
            $lm = "$(Get-ExecutionPolicy -Scope LocalMachine)"
            $gp = @("$(Get-ExecutionPolicy -Scope MachinePolicy)", "$(Get-ExecutionPolicy -Scope UserPolicy)") | Where-Object { $_ -ne 'Undefined' }
            $blocking = @('Restricted', 'AllSigned')
            $needsFix = ($blocking -contains $cu) -or ($cu -eq 'Undefined' -and ($blocking + 'Undefined') -contains $lm)
            if (-not $needsFix) { Log "  Política d'execució correcta ($cu / $lm)."; return }
            if ($gp) { Log "  La política d'execució la fixa l'empresa (GPO: $($gp -join ', ')). No es pot canviar, però l'aplicació funcionarà igualment."; return }
            Log "  Política d'execució restrictiva ($lm). La canvio a RemoteSigned només per al teu usuari..."
            try { Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force } catch {
                # Si no dona error, avisa igualment que l'ha "sobreescrit" el -ExecutionPolicy Bypass d'aquest procés.
            }
            if ("$(Get-ExecutionPolicy -Scope CurrentUser)" -eq 'RemoteSigned') { Log '  Fet: ara npm també funcionarà a PowerShell.' }
            else { Log "  No s'ha pogut canviar la política, però això no afecta aquesta aplicació." }
        } catch {
            Log "  No s'ha pogut revisar la política d'execució: $($_.Exception.Message)"
        }
    }

    function Get-NpmDiagnosis([string]$text) {
        if ($text -match 'EPERM|EBUSY|EACCES') { return "Fitxers bloquejats (antivirus, OneDrive o una altra finestra amb npm oberta)." }
        if ($text -match 'UNABLE_TO_GET_ISSUER_CERT|SELF_SIGNED_CERT|CERT_') { return "Problema de certificats SSL: sol passar amb un proxy corporatiu o un antivirus que inspecciona HTTPS. Demana al teu informàtic el certificat i configura'l amb: npm config set cafile <fitxer.pem>" }
        if ($text -match 'ETIMEDOUT|ECONNRESET|ENOTFOUND|EAI_AGAIN|ECONNREFUSED') { return "Problema de xarxa o de proxy. Comprova la connexió a Internet (o configura: npm config set proxy http://servidor:port)." }
        if ($text -match 'ENOENT') { return "Falta una carpeta que npm necessita (normalment %APPDATA%\npm)." }
        if ($text -match 'EINTEGRITY') { return "La memòria cau de npm està malmesa." }
        return $null
    }

    try {
        Log '=== Comprovant dependències ==='

        # ---------- 1. Política d'execució ----------
        Log '[1/5] Política d''execució de PowerShell'
        Repair-ExecutionPolicy

        # ---------- 2. Node.js >= 18 ----------
        Log '[2/5] Node.js (yoinks necessita la versió 18 o posterior)'
        $node = Get-NodeExe
        $major = 0
        if ($node) { $major = Get-NodeMajor $node }
        if (-not $node) {
            Log '  Node.js no està instal·lat.'
            Install-Node
        } elseif ($major -lt 18) {
            Log "  Node.js v$major és massa antic."
            Install-Node
        }
        $node = Get-NodeExe
        if (-not $node) { throw "No s'ha pogut instal·lar Node.js. Instal·la'l manualment des de https://nodejs.org i torna a provar." }
        $major = Get-NodeMajor $node
        if ($major -lt 18) { throw "Continua instal·lat Node.js v$major. Desinstal·la'l des de Configuració > Aplicacions i torna a provar." }
        Log "  OK: Node.js $(& $node --version) a $node"
        $sync.Node = $node

        # ---------- 3. npm + yoinks ----------
        Log '[3/5] npm i yoinks'
        # Fem servir npm.cmd i NO npm (que a PowerShell és npm.ps1 i la política el pot bloquejar)
        $npm = Join-Path (Split-Path $node) 'npm.cmd'
        if (-not (Test-Path $npm)) {
            $g = Get-Command npm.cmd -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($g) { $npm = $g.Source } else { throw "No s'ha trobat npm.cmd. Reinstal·la Node.js des de https://nodejs.org" }
        }
        # Error conegut: ENOENT perquè %APPDATA%\npm no existeix
        $appNpm = Join-Path $env:APPDATA 'npm'
        if (-not (Test-Path $appNpm)) { New-Item -ItemType Directory -Path $appNpm -Force | Out-Null; Log "  Creada la carpeta $appNpm" }

        $root = "$(& $npm root -g 2>$null | Select-Object -Last 1)".Trim()
        if (-not $root) { throw "npm no respon. Prova de reiniciar l'ordinador (sovint passa just després d'instal·lar Node.js)." }
        $yoinksPkg = Join-Path $root 'yoinks\package.json'

        if (Test-Path $yoinksPkg) {
            $ver = (Get-Content $yoinksPkg -Raw | ConvertFrom-Json).version
            Log "  OK: yoinks $ver ja està instal·lat."
        } else {
            Log '  Instal·lant yoinks (npm install -g yoinks)...'
            $r = Invoke-Logged $env:ComSpec "/d /s /c `"`"$npm`" install -g yoinks --no-fund --no-audit`""
            if ($r.Code -ne 0) {
                $why = Get-NpmDiagnosis $r.Err
                if ($why) { Log "  Diagnòstic: $why" }
                Log '  Netejo la memòria cau de npm i torno a provar...'
                Invoke-Logged $env:ComSpec "/d /s /c `"`"$npm`" cache clean --force`"" | Out-Null
                Start-Sleep -Seconds 2
                $r = Invoke-Logged $env:ComSpec "/d /s /c `"`"$npm`" install -g yoinks --no-fund --no-audit`""
                if ($r.Code -ne 0) {
                    $why = Get-NpmDiagnosis $r.Err
                    if (-not $why) { $why = 'Revisa el registre de dalt.' }
                    throw "No s'ha pogut instal·lar yoinks. $why"
                }
            }
            if (-not (Test-Path $yoinksPkg)) { throw "npm diu que ha instal·lat yoinks, però no es troba a $root" }
            Log '  OK: yoinks instal·lat.'
        }

        # ---------- 4. ffmpeg (ve amb yoinks a través de ffmpeg-static) ----------
        Log '[4/5] ffmpeg (per unir vídeo+àudio en alta qualitat i crear MP3)'
        $ffStatic = Join-Path $root 'yoinks\node_modules\ffmpeg-static'
        $ff = $null
        foreach ($c in @((Join-Path $ffStatic 'ffmpeg.exe'), (Join-Path $root 'ffmpeg-static\ffmpeg.exe'))) {
            if (Test-Path $c) { $ff = $c; break }
        }
        if (-not $ff -and (Test-Path (Join-Path $ffStatic 'install.js'))) {
            # Si npm té "ignore-scripts" activat, ffmpeg-static no s'ha baixat el binari
            Log '  ffmpeg-static no té el binari. Executo el seu instal·lador...'
            Invoke-Logged $node "`"$(Join-Path $ffStatic 'install.js')`"" | Out-Null
            if (Test-Path (Join-Path $ffStatic 'ffmpeg.exe')) { $ff = Join-Path $ffStatic 'ffmpeg.exe' }
        }
        if (-not $ff) {
            $c = Get-Command ffmpeg.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($c) { $ff = $c.Source }
        }
        if (-not $ff) {
            $winget = Get-Command winget.exe -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($winget) {
                Log '  Instal·lant ffmpeg amb winget...'
                Invoke-Logged $winget.Source 'install --id Gyan.FFmpeg -e --silent --accept-package-agreements --accept-source-agreements' | Out-Null
                Update-PathFromRegistry
                $c = Get-Command ffmpeg.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
                if ($c) { $ff = $c.Source }
            }
        }
        if (-not $ff) { throw "No s'ha trobat ffmpeg. Pot ser que l'antivirus l'hagi eliminat: revisa'n la quarantena." }
        Log "  OK: $ff"
        $sync.Ffmpeg = $ff

        # ---------- 5. yt-dlp (el motor de yoinks) ----------
        Log '[5/5] yt-dlp (el motor de descàrrega que fa servir yoinks)'
        $binDir = Join-Path $env:USERPROFILE '.yoinks\bin'   # la mateixa carpeta que fa servir yoinks
        $yt = Join-Path $binDir 'yt-dlp.exe'
        if (-not (Test-Path $yt)) {
            New-Item -ItemType Directory -Path $binDir -Force | Out-Null
            Log '  Baixant yt-dlp.exe des de GitHub...'
            $tmp = "$yt.part"
            Invoke-WebRequest 'https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe' -OutFile $tmp -UseBasicParsing
            Move-Item $tmp $yt -Force
            Start-Sleep -Seconds 1
            if (-not (Test-Path $yt)) { throw "L'antivirus ha eliminat yt-dlp.exe (fals positiu habitual). Afegeix una excepció per a $binDir i torna a provar." }
        } else {
            # YouTube canvia sovint; un yt-dlp antic és la causa número 1 de les errades
            Log '  Buscant actualitzacions de yt-dlp...'
            Invoke-Logged $yt '-U' | Out-Null
        }
        $v = "$(& $yt --version 2>$null)".Trim()
        if (-not $v) { throw "yt-dlp.exe no s'executa. Revisa la quarantena de l'antivirus ($yt)." }
        Log "  OK: yt-dlp $v"
        $sync.YtDlp = $yt

        Log '=== Tot a punt! ==='
        $sync.Queue.Enqueue(@{ T = 'ready' })
    } catch {
        Log "ERROR: $($_.Exception.Message)"
        $sync.Queue.Enqueue(@{ T = 'fail'; Text = $_.Exception.Message })
    }
}

# ======================================================================
#  FIL 2: descàrregues (una darrere l'altra)
# ======================================================================
$downloadScript = {
    param($sync, $jobs)

    function Log([string]$t) { $sync.Queue.Enqueue(@{ T = 'log'; Text = $t }) }
    function Send([int]$row, [string]$text) { $sync.Queue.Enqueue(@{ T = 'row'; Row = $row; Text = $text }) }
    # Posa cada argument entre cometes. Una barra final abans de la cometa ("C:\x\") l'escaparia.
    # Cometes per a la línia d'ordres de Windows: les barres invertides només són especials
    # just abans d'una cometa o al final, i aleshores cal doblar-les.
    function Q([string]$s) { '"' + (($s -replace '(\\*)"', '$1$1\"') -replace '(\\+)$', '$1$1') + '"' }

    $summary = @{}   # fila -> resultats ja acabats (p. ex. "Vídeo ✔")
    $ok = 0; $bad = 0

    foreach ($job in $jobs) {
        $row = [int]$job.Row
        if (-not $summary.ContainsKey($row)) { $summary[$row] = @() }
        $label = 'Àudio'
        if ($job.Mode -eq 'video') { $label = 'Vídeo' }
        $prefix = ''
        if ($summary[$row].Count) { $prefix = ($summary[$row] -join ' · ') + ' · ' }

        if ($sync.Cancel) { Send $row ($prefix + 'Cancel·lat'); continue }

        $dir = "$($job.Dir)".TrimEnd('\')
        if ($dir -match ':$') { $dir += '\.' }   # "D:" sol vol dir "carpeta actual de D:"
        try { New-Item -ItemType Directory -Path $dir -Force | Out-Null } catch {
            Send $row ($prefix + "$label ✖ No es pot crear la carpeta"); Log "✖ No es pot crear $dir : $($_.Exception.Message)"; $bad++; continue
        }

        $a = New-Object System.Collections.Generic.List[string]
        $a.AddRange([string[]]@('--newline', '--no-playlist', '--no-mtime', '--encoding', 'utf-8', '--embed-metadata'))
        $a.AddRange([string[]]@('--ffmpeg-location', (Q $sync.Ffmpeg)))
        # Des de finals de 2025, yt-dlp necessita un motor JavaScript per a YouTube.
        # Fem servir el Node.js que ja hem instal·lat per a yoinks.
        $a.AddRange([string[]]@('--js-runtimes', (Q "node:$($sync.Node)")))
        $a.AddRange([string[]]@('-P', (Q $dir), '-o', (Q '%(title)s.%(ext)s')))
        if ($job.Mode -eq 'video') {
            # Màxima resolució i fps; si hi ha empat, millor el format compatible amb MP4
            $a.AddRange([string[]]@('-f', (Q 'bv*+ba/b'), '-S', (Q 'res,fps,ext:mp4:m4a'), '--merge-output-format', 'mp4'))
        } else {
            $a.AddRange([string[]]@('-f', (Q 'ba/b'), '-x', '--audio-format', 'mp3', '--audio-quality', '0'))
        }
        $a.Add((Q $job.Url))

        Log "▶ $label : $($job.Url)  →  $dir"
        Send $row ($prefix + "${label}: començant...")

        try {
            $psi = New-Object System.Diagnostics.ProcessStartInfo
            $psi.FileName = $sync.YtDlp
            $psi.Arguments = ($a -join ' ')
            $psi.UseShellExecute = $false
            $psi.CreateNoWindow = $true
            $psi.RedirectStandardOutput = $true
            $psi.RedirectStandardError = $true
            $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
            $psi.StandardErrorEncoding = [Text.Encoding]::UTF8
            $psi.EnvironmentVariables['PYTHONUTF8'] = '1'
            $p = [System.Diagnostics.Process]::Start($psi)
            $sync.Proc = $p
            $errTask = $p.StandardError.ReadToEndAsync()
            $part = 0
            while ($null -ne ($line = $p.StandardOutput.ReadLine())) {
                if ($line -match '^\[download\] Destination:') { $part++ }
                elseif ($line -match '^\[download\]\s+([\d\.]+)%(?:.*?\bat\s+(\S+))?(?:.*?\bETA\s+(\S+))?') {
                    $txt = "$label $($Matches[1])%"
                    if ($part -gt 1) { $txt = "$label (part $part) $($Matches[1])%" }
                    if ($Matches[2] -and $Matches[2] -ne 'Unknown') { $txt += " · $($Matches[2])" }
                    if ($Matches[3] -and $Matches[3] -ne 'Unknown') { $txt += " · queden $($Matches[3])" }
                    Send $row ($prefix + $txt)
                }
                elseif ($line -match '^\[(Merger|ExtractAudio|VideoConvertor|Metadata)\]') { Send $row ($prefix + "${label}: processant amb ffmpeg...") }
                elseif ($line -match 'has already been downloaded') { Log "  (ja existia) $line" }
            }
            $p.WaitForExit()
            $err = $errTask.Result
            $sync.Proc = $null

            if ($sync.Cancel) {
                $summary[$row] += "$label cancel·lat"
                Log "  Cancel·lat."
            } elseif ($p.ExitCode -eq 0) {
                $summary[$row] += "$label ✔"
                $ok++
            } else {
                $lines = @($err -split "`r?`n" | Where-Object { $_.Trim() })
                $msg = $lines | Where-Object { $_ -match 'ERROR' } | Select-Object -Last 1
                if (-not $msg) { $msg = $lines | Select-Object -Last 1 }
                $short = ("$msg" -replace '^ERROR:\s*', '' -replace '^\[[^\]]+\]\s*[^:]*:\s*', '')
                if ($short.Length -gt 90) { $short = $short.Substring(0, 90) + '…' }
                $summary[$row] += "$label ✖ $short"
                foreach ($l in $lines) { Log "  $l" }
                $bad++
            }
        } catch {
            $summary[$row] += "$label ✖ $($_.Exception.Message)"
            Log "  ✖ $($_.Exception.Message)"
            $bad++
        }
        Send $row ($summary[$row] -join ' · ')
    }
    $sync.Queue.Enqueue(@{ T = 'done'; Ok = $ok; Bad = $bad })
}

# ======================================================================
#  FIL 3: títols dels vídeos (per saber què hi ha a cada fila)
# ======================================================================
$titleScript = {
    param($sync)
    # Cometes per a la línia d'ordres de Windows: les barres invertides només són especials
    # just abans d'una cometa o al final, i aleshores cal doblar-les.
    function Q([string]$s) { '"' + (($s -replace '(\\*)"', '$1$1\"') -replace '(\\+)$', '$1$1') + '"' }
    $req = $null
    while (-not $sync.Closing -and $sync.TitleQueue.TryDequeue([ref]$req)) {
        $text = $null
        try {
            # -O només escriu el títol (no baixa res). En una llista: el seu nom, mirant només el 1r element.
            $a = @('--no-warnings', '--skip-download', '--flat-playlist', '-I', '1', '--encoding', 'utf-8',
                   '--js-runtimes', (Q "node:$($sync.Node)"), '-O', (Q '%(playlist_title,title)s'), (Q $req.Url))
            $psi = New-Object System.Diagnostics.ProcessStartInfo
            $psi.FileName = $sync.YtDlp
            $psi.Arguments = ($a -join ' ')
            $psi.UseShellExecute = $false
            $psi.CreateNoWindow = $true
            $psi.RedirectStandardOutput = $true
            $psi.RedirectStandardError = $true
            $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
            $psi.StandardErrorEncoding = [Text.Encoding]::UTF8
            $psi.EnvironmentVariables['PYTHONUTF8'] = '1'
            $p = [System.Diagnostics.Process]::Start($psi)
            $sync.TitleProc = $p
            $outTask = $p.StandardOutput.ReadToEndAsync()
            $errTask = $p.StandardError.ReadToEndAsync()
            if (-not $p.WaitForExit(90000)) {
                try { $p.Kill() } catch {}
                $text = "✖ no s'ha pogut llegir el títol (temps esgotat)"
            } else {
                $first = @($outTask.Result -split "`r?`n" | ForEach-Object { $_.Trim() } | Where-Object { $_ -and $_ -ne 'NA' }) | Select-Object -First 1
                if ($first) {
                    $text = $first
                } else {
                    $e = @($errTask.Result -split "`r?`n" | Where-Object { $_ -match 'ERROR' }) | Select-Object -Last 1
                    $short = ("$e" -replace '^ERROR:\s*', '' -replace '^\[[^\]]+\]\s*[^:]*:\s*', '').Trim()
                    if ($short.Length -gt 70) { $short = $short.Substring(0, 70) + '…' }
                    if (-not $short) { $short = "no s'ha pogut llegir el títol" }
                    $text = "✖ $short"
                }
            }
        } catch {
            $text = "✖ $($_.Exception.Message)"
        }
        $sync.TitleProc = $null
        $sync.Queue.Enqueue(@{ T = 'title'; Id = $req.Id; Text = $text })
    }
    $sync.Queue.Enqueue(@{ T = 'titlesdone' })
}

# ======================================================================
#  Funcions auxiliars de la interfície
# ======================================================================
function Start-Worker([scriptblock]$script, [object[]]$arguments) {
    $ps = [powershell]::Create()
    $null = $ps.AddScript($script.ToString())
    foreach ($arg in $arguments) { $null = $ps.AddArgument($arg) }
    return @{ PS = $ps; Handle = $ps.BeginInvoke() }
}

function Stop-Worker($w) {
    if (-not $w) { return }
    try { $w.PS.EndInvoke($w.Handle) | Out-Null } catch {}
    try { $w.PS.Dispose() } catch {}
}

# La carpeta Descàrregues real (pot ser a OneDrive o en un altre disc)
function Get-DownloadsFolder {
    $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders'
    $guid = '{374DE290-123F-4565-9164-39C4925E467B}'
    try {
        $v = (Get-ItemProperty -Path $key -Name $guid -ErrorAction Stop).$guid
        if ($v) { return [Environment]::ExpandEnvironmentVariables($v) }
    } catch {}
    return Join-Path $env:USERPROFILE 'Downloads'
}

# Carpeta de destinació: la de la fila; si no, la general; si no, Descàrregues.
# Un nom ("Concerts") crea una subcarpeta dins de Descàrregues; una ruta completa (D:\Vídeos) es fa servir tal qual.
function Resolve-TargetDir([string]$rowFolder) {
    $f = "$rowFolder".Trim()
    if (-not $f) { $f = "$($txtGlobal.Text)".Trim() }
    $f = $f.Trim('"').Trim()
    $dl = Get-DownloadsFolder
    if (-not $f) { return $dl }
    if ($f -match '^([a-zA-Z]:\\|\\\\)') { return $f }
    $parts = @($f -split '[\\/]+' | ForEach-Object {
        $n = ($_ -replace '[<>:"|?*\x00-\x1F]', '_').Trim().TrimEnd('.').Trim()
        if ($n -match '^(CON|PRN|AUX|NUL|COM\d|LPT\d)$') { $n = "${n}_" }
        $n
    } | Where-Object { $_ })
    if (-not $parts.Count) { return $dl }
    return Join-Path $dl ($parts -join '\')
}

function Test-Checked($v) { return ($v -is [bool] -and $v) }

function Get-DataRows { return @($grid.Rows | Where-Object { -not $_.IsNewRow }) }

# Neteja les URL de YouTube: deixa només el vídeo, sense "&list=", "&index=", "&t=", "?si="...
# Accepta watch?v=, youtu.be/, shorts/, live/, embed/ i music.youtube.com.
# Les URL que no són d'un vídeo concret (una llista, un canal) i les d'altres webs es deixen tal qual.
function Get-CleanUrl([string]$url) {
    $u = "$url".Trim()
    if ($u -notmatch '^https?://([a-z0-9-]+\.)*(youtube\.com|youtube-nocookie\.com|youtu\.be)(/|$)') { return $u }
    $id = $null
    if ($u -cmatch '[?&]v=([A-Za-z0-9_-]{11})') { $id = $Matches[1] }
    elseif ($u -cmatch '(?i:youtu\.be)/([A-Za-z0-9_-]{11})') { $id = $Matches[1] }
    elseif ($u -cmatch '/(?i:shorts|live|embed|v)/([A-Za-z0-9_-]{11})') { $id = $Matches[1] }
    if ($id) { return "https://www.youtube.com/watch?v=$id" }
    return $u
}

# Webs on un enllaç copiat s'afegeix sol a la llista, i quin camí té un enllaç de vídeo.
# Una portada, un perfil o una cerca no hi encaixen, i així no embruten la cua.
# (La mateixa taula que autoSites a macos/Sources/Descarregador/UrlTools.swift.)
# La primera web que coincideix decideix: per això els subdominis concrets van primer.
# "v1.10.0" és més nova que "1.9.2"? Compara números, no text. El que va després d'un "-" no compta.
# (La mateixa regla que Versions.isNewer a macos/Sources/Descarregador/UrlTools.swift.)
function Test-NewerVersion([string]$candidate, [string]$current) {
    $a = @(); $b = @()
    foreach ($p in (($candidate.Trim() -replace '^[vV]', '') -replace '-.*$', '').Split('.')) { $x = 0; [void][int]::TryParse($p, [ref]$x); $a += $x }
    foreach ($p in (($current.Trim() -replace '^[vV]', '') -replace '-.*$', '').Split('.')) { $x = 0; [void][int]::TryParse($p, [ref]$x); $b += $x }
    for ($i = 0; $i -lt [Math]::Max($a.Count, $b.Count); $i++) {
        $x = 0; if ($i -lt $a.Count) { $x = $a[$i] }
        $y = 0; if ($i -lt $b.Count) { $y = $b[$i] }
        if ($x -ne $y) { return ($x -gt $y) }
    }
    return $false
}

# L'enllaç (ja netejat) és d'un vídeo d'una web coneguda? Només aquests s'afegeixen sols.
function Test-AutoAddUrl([string]$url) {
    $autoSites = @(
        @('youtube.com',     '^/(watch\?v=[A-Za-z0-9_-]{11}$|playlist\?list=)'),
        @('vimeo.com',       '^/(\d+|channels/[^/]+/\d+)(/|$|\?)'),
        @('dailymotion.com', '^/video/'),
        @('dai.ly',          '^/\w+'),
        @('vm.tiktok.com',   '^/\w+'),
        @('vt.tiktok.com',   '^/\w+'),
        @('tiktok.com',      '^/(@[^/]+/video/\d+|t/\w+)'),
        @('instagram.com',   '^/(p|reel|reels|tv)/'),
        @('facebook.com',    '^/(watch/?\?v=|reel/|[^/]+/videos/|share/[vr]/)'),
        @('fb.watch',        '^/\w+'),
        @('x.com',           '^/[^/]+/status/\d+'),
        @('twitter.com',     '^/[^/]+/status/\d+'),
        @('twitch.tv',       '^/(videos/\d+|[^/]+/clip/)'),
        @('soundcloud.com',  '^/(?!(search|discover|you|stream|upload|charts|pages|settings)(/|$))[^/]+/[^/?]+'),
        @('bandcamp.com',    '^/(track|album)/'),
        @('reddit.com',      '^/r/[^/]+/comments/'),
        @('bilibili.com',    '^/video/'),
        @('ted.com',         '^/talks/'),
        @('archive.org',     '^/details/'),
        @('bsky.app',        '^/profile/[^/]+/post/')
    )
    $m = [regex]::Match($url, '^https?://([^/?#:]+)(?::\d+)?([^#]*)', 'IgnoreCase')
    if (-not $m.Success) { return $false }
    $hostName = $m.Groups[1].Value.ToLowerInvariant()
    $path = $m.Groups[2].Value
    foreach ($site in $autoSites) {
        if ($hostName -eq $site[0] -or $hostName.EndsWith('.' + $site[0])) {
            return [regex]::IsMatch($path, $site[1])
        }
    }
    return $false
}

function Add-Urls([string]$text) {
    if ($grid.Columns.Count -lt 6) {
        [System.Windows.Forms.MessageBox]::Show($form, "La llista no s'ha creat bé (falten columnes). Mira el registre de la part de baix i envia'n el text.", 'Descarregador', 'OK', 'Error') | Out-Null
        return
    }
    $existing = @{}
    foreach ($r in Get-DataRows) { $existing["$($r.Cells['Url'].Value)".Trim()] = $true }
    $added = 0; $skipped = 0; $cleaned = 0; $dupes = 0
    foreach ($line in ($text -split "\r?\n")) {
        if (-not $line.Trim()) { continue }
        $found = [regex]::Matches($line, 'https?://[^\s"''<>]+')
        if ($found.Count -eq 0) { $skipped++; continue }
        foreach ($m in $found) {
            $raw = $m.Value.TrimEnd(',', ';', ')')
            $u = Get-CleanUrl $raw
            if ($u -ne $raw) { $cleaned++ }
            if ($existing.ContainsKey($u)) { $dupes++; continue }
            $existing[$u] = $true
            $i = $grid.Rows.Add()
            $row = $grid.Rows[$i]
            $row.Cells['Url'].Value = $u
            $row.Cells['Video'].Value = $true
            $row.Cells['Audio'].Value = $false
            Request-Title $row
            $added++
        }
    }
    $msg = "Afegides $added URL."
    if ($skipped) { $msg += " S'han ignorat $skipped línies sense URL." }
    if ($cleaned) { $msg += " $cleaned URL de YouTube netejades (sense llista ni paràmetres)." }
    if ($dupes) { $msg += " $dupes repetides no s'han afegit." }
    Write-Log $msg
}

# Text copiat en una altra aplicació: només hi entren els enllaços de vídeo de webs conegudes
function Add-CopiedText([string]$text) {
    if ($grid.Columns.Count -lt 6) { return }
    $existing = @{}
    foreach ($r in Get-DataRows) { $existing["$($r.Cells['Url'].Value)".Trim()] = $true }
    foreach ($m in [regex]::Matches($text, 'https?://[^\s"''<>]+')) {
        $u = Get-CleanUrl ($m.Value.TrimEnd(',', ';', ')'))
        if (-not (Test-AutoAddUrl $u) -or $existing.ContainsKey($u)) { continue }   # webs desconegudes: només a mà
        $existing[$u] = $true
        $i = $grid.Rows.Add()
        $row = $grid.Rows[$i]
        $row.Cells['Url'].Value = $u
        $row.Cells['Video'].Value = $true
        $row.Cells['Audio'].Value = $false
        Request-Title $row
        Write-Log "📋 Afegit des del porta-retalls: $u"
    }
}

# Comptador del porta-retalls de Windows: canvia cada vegada que es copia alguna cosa, i
# llegir-lo no toca el contingut. Així només llegim el text quan hi ha una còpia nova.
$script:clipSeqOk = $false
try {
    Add-Type -Namespace CineOliva -Name Clip -MemberDefinition '[DllImport("user32.dll")] public static extern uint GetClipboardSequenceNumber();' -ErrorAction Stop
    $script:clipSeqOk = $true
} catch { $script:clipSeqError = "Comptador del porta-retalls no disponible: es compararà el text ($($_.Exception.Message))" }

function Get-ClipboardMark {
    if ($script:clipSeqOk) { return [CineOliva.Clip]::GetClipboardSequenceNumber() }
    try { return [System.Windows.Forms.Clipboard]::GetText() } catch { return $script:lastClipMark }
}

# Cada fila té un identificador fix (Tag): el títol arriba més tard i les files es poden esborrar mentrestant
$script:nextRowId = 0
function Request-Title($row) {
    if ($null -eq $row -or $row.IsNewRow) { return }
    $url = "$($row.Cells['Url'].Value)".Trim()
    if ($url -notmatch '^https?://\S+$') { $row.Cells['Titol'].Value = ''; return }
    $script:nextRowId++
    $row.Tag = $script:nextRowId          # un Id nou: si la URL canvia, el títol antic s'ignora
    $row.Cells['Titol'].Value = '⏳ cercant el títol...'
    $sync.TitleQueue.Enqueue(@{ Id = $row.Tag; Url = $url })
    Start-TitleWorker
}

function Start-TitleWorker {
    if ($script:ready -and -not $script:titleWorker -and $sync.TitleQueue.Count -gt 0) {
        $script:titleWorker = Start-Worker $titleScript @(, $sync)
    }
}

function Write-Log([string]$t) { $txtLog.AppendText($t + "`r`n") }

function Set-AllChecks([bool]$value) {
    $grid.EndEdit() | Out-Null
    foreach ($r in Get-DataRows) { $r.Cells['Video'].Value = $value; $r.Cells['Audio'].Value = $value }
}

function Set-Busy([bool]$busy) {
    $script:busy = $busy
    $btnDownload.Enabled = (-not $busy) -and $script:ready
    $btnCancel.Enabled = $busy
    foreach ($b in @($btnPaste, $btnAll, $btnNone, $btnRemove, $btnClear, $btnBrowse)) { $b.Enabled = -not $busy }
    $txtGlobal.ReadOnly = $busy
    $grid.ReadOnly = $busy
    $grid.AllowUserToAddRows = -not $busy
    $grid.AllowUserToDeleteRows = -not $busy
    if ($busy) { $progress.Style = 'Marquee' } else { $progress.Style = 'Blocks'; $progress.Value = 0 }
}

# ======================================================================
#  Interfície
# ======================================================================
$script:startupErrors = @()   # errors no fatals en construir la finestra
$Error.Clear()
$font = New-Object System.Drawing.Font('Segoe UI', 9.5)

$form = New-Object System.Windows.Forms.Form
$script:AppVersion = '1.3.0'   # canvia-ho també a exe/Launcher.cs i ../macos/Sources/Descarregador/App.swift
$form.Text = "Descarregador de vídeos $script:AppVersion (yoinks · yt-dlp)"
$form.Size = New-Object System.Drawing.Size(1100, 720)
$form.MinimumSize = New-Object System.Drawing.Size(800, 500)
$form.StartPosition = 'CenterScreen'
$form.Font = $font
$form.KeyPreview = $true
# Quan s'executa des de l'exe, la finestra fa servir la icona de l'exe
try { $form.Icon = [System.Drawing.Icon]::ExtractAssociatedIcon([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName) } catch {}

# ---------- Barra superior ----------
$top = New-Object System.Windows.Forms.FlowLayoutPanel
$top.Dock = 'Top'; $top.AutoSize = $true; $top.Padding = New-Object System.Windows.Forms.Padding(8, 8, 8, 0); $top.WrapContents = $true

function New-Button([string]$text, [int]$w = 0) {
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $text; $b.AutoSize = $true; $b.Height = 30; $b.Margin = New-Object System.Windows.Forms.Padding(0, 0, 6, 6)
    if ($w) { $b.AutoSize = $false; $b.Width = $w }
    return $b
}
$btnPaste  = New-Button 'Enganxar URL (Ctrl+V)'
$btnAll    = New-Button '☑ Seleccionar-ho tot'
$btnNone   = New-Button '☐ Desseleccionar-ho tot'
$btnRemove = New-Button 'Treure files seleccionades'
$btnClear  = New-Button 'Buidar llista'
$top.Controls.AddRange(@($btnPaste, $btnAll, $btnNone, $btnRemove, $btnClear))

# Activat cada vegada que s'obre; no es desactiva mentre es descarrega (és quan més serveix)
$chkClip = New-Object System.Windows.Forms.CheckBox
$chkClip.Text = '📋 Afegir els enllaços copiats'
$chkClip.Checked = $true
$chkClip.AutoSize = $true
$chkClip.Margin = New-Object System.Windows.Forms.Padding(14, 7, 6, 6)
$top.Controls.Add($chkClip)

$lblGlobal = New-Object System.Windows.Forms.Label
$lblGlobal.Text = 'Carpeta per a totes (buit = Descàrregues):'
$lblGlobal.AutoSize = $true; $lblGlobal.Margin = New-Object System.Windows.Forms.Padding(20, 7, 4, 0)
$txtGlobal = New-Object System.Windows.Forms.TextBox
$txtGlobal.Width = 220; $txtGlobal.Margin = New-Object System.Windows.Forms.Padding(0, 3, 4, 6)
$btnBrowse = New-Button 'Examinar...'
$top.Controls.AddRange(@($lblGlobal, $txtGlobal, $btnBrowse))

# ---------- Graella ----------
$grid = New-Object System.Windows.Forms.DataGridView
$grid.Dock = 'Fill'
$grid.AllowUserToAddRows = $true
$grid.AllowUserToResizeRows = $false
$grid.RowHeadersWidth = 28
$grid.SelectionMode = 'FullRowSelect'
$grid.BackgroundColor = [System.Drawing.SystemColors]::Window
$grid.ColumnHeadersHeightSizeMode = 'AutoSize'

$colTitle = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
$colTitle.Name = 'Titol'; $colTitle.HeaderText = 'Títol'; $colTitle.Width = 280; $colTitle.MinimumWidth = 120; $colTitle.ReadOnly = $true
$colUrl = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
$colUrl.Name = 'Url'; $colUrl.HeaderText = 'URL (una per fila)'; $colUrl.Width = 300; $colUrl.MinimumWidth = 200
$colVideo = New-Object System.Windows.Forms.DataGridViewCheckBoxColumn
$colVideo.Name = 'Video'; $colVideo.HeaderText = 'Vídeo'; $colVideo.Width = 70
$colAudio = New-Object System.Windows.Forms.DataGridViewCheckBoxColumn
$colAudio.Name = 'Audio'; $colAudio.HeaderText = 'Àudio (MP3)'; $colAudio.Width = 90
$colDir = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
$colDir.Name = 'Carpeta'; $colDir.HeaderText = 'Carpeta (opcional)'; $colDir.Width = 170
$colState = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
$colState.Name = 'Estat'; $colState.HeaderText = 'Estat'; $colState.Width = 300; $colState.ReadOnly = $true
# Una per una (i no amb AddRange): si alguna fallés, les altres hi serien igualment
foreach ($c in @($colTitle, $colUrl, $colVideo, $colAudio, $colDir, $colState)) {
    try {
        [void]$grid.Columns.Add([System.Windows.Forms.DataGridViewColumn]$c)
        $c.SortMode = [System.Windows.Forms.DataGridViewColumnSortMode]::NotSortable
    } catch {
        $script:startupErrors += "No s'ha pogut crear la columna '$($c.Name)': $($_.Exception.Message)"
    }
}
# "Fill" un cop la columna ja és a la graella
try { $colUrl.AutoSizeMode = [System.Windows.Forms.DataGridViewAutoSizeColumnMode]::Fill } catch {
    $script:startupErrors += "AutoSizeMode de la columna URL: $($_.Exception.Message)"
}
if ($grid.Columns.Count -lt 6) {
    $script:startupErrors += "La graella només té $($grid.Columns.Count) de 6 columnes."
}
$colVideo.ToolTipText = 'Clica la capçalera per marcar/desmarcar tots els vídeos'
$colAudio.ToolTipText = 'Clica la capçalera per marcar/desmarcar tots els àudios'
$colDir.ToolTipText = 'Un nom crea una subcarpeta a Descàrregues. També pots posar una ruta completa (D:\Vídeos).'

# ---------- Part inferior ----------
$bottom = New-Object System.Windows.Forms.Panel
$bottom.Dock = 'Bottom'; $bottom.Height = 230; $bottom.Padding = New-Object System.Windows.Forms.Padding(8, 4, 8, 8)

$actions = New-Object System.Windows.Forms.FlowLayoutPanel
$actions.Dock = 'Top'; $actions.Height = 40
$btnDownload = New-Button '⬇ Descarregar' 150
$btnDownload.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
$btnDownload.Enabled = $false
$btnCancel = New-Button 'Cancel·lar'; $btnCancel.Enabled = $false
$btnOpen = New-Button 'Obrir carpeta'
$btnRetry = New-Button 'Tornar a comprovar dependències'; $btnRetry.Visible = $false
$progress = New-Object System.Windows.Forms.ProgressBar
$progress.Width = 180; $progress.Height = 22; $progress.Margin = New-Object System.Windows.Forms.Padding(10, 4, 6, 0); $progress.MarqueeAnimationSpeed = 30
$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.AutoSize = $true; $lblStatus.Margin = New-Object System.Windows.Forms.Padding(6, 8, 0, 0)
$lblStatus.Text = 'Comprovant dependències...'
$actions.Controls.AddRange(@($btnDownload, $btnCancel, $btnOpen, $btnRetry, $progress, $lblStatus))

$txtLog = New-Object System.Windows.Forms.TextBox
$txtLog.Dock = 'Fill'; $txtLog.Multiline = $true; $txtLog.ReadOnly = $true; $txtLog.ScrollBars = 'Vertical'
$txtLog.Font = New-Object System.Drawing.Font('Consolas', 9)
$txtLog.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)

# Peu discret: d'on surt el programa (esquerra) i l'enllaç de suport (dreta)
$script:githubUrl = 'https://github.com/losimo/CineOliva'
$script:coffeeUrl = 'https://buymeacoffee.com/albertsimo'
function New-FooterLink([string]$text, [string]$url, [string]$dock) {
    $l = New-Object System.Windows.Forms.LinkLabel
    $l.Text = $text; $l.Tag = $url
    $l.Dock = $dock; $l.AutoSize = $true
    $l.LinkBehavior = [System.Windows.Forms.LinkBehavior]::HoverUnderline
    $l.LinkColor = [System.Drawing.Color]::FromArgb(110, 110, 110)
    $l.ActiveLinkColor = [System.Drawing.Color]::FromArgb(220, 38, 38)
    $l.Padding = New-Object System.Windows.Forms.Padding(0, 4, 0, 0)
    $l.Add_LinkClicked({
        param($s, $e)
        try { Start-Process $s.Tag } catch {
            [System.Windows.Forms.Clipboard]::SetText($s.Tag)
            Write-Log "No s'ha pogut obrir el navegador. Enllaç copiat: $($s.Tag)"
        }
    })
    return $l
}
$footer = New-Object System.Windows.Forms.Panel
$footer.Dock = 'Bottom'; $footer.Height = 22
$lnkGithub = New-FooterLink "Codi font: github.com/losimo/CineOliva" $script:githubUrl 'Left'
$lnkCoffee = New-FooterLink "☕ T'és útil? Convida'm a un cafè" $script:coffeeUrl 'Right'
$footer.Controls.Add($lnkGithub)
$footer.Controls.Add($lnkCoffee)
# Al mig, només si GitHub té una versió més nova (vegeu Start-UpdateCheck)
$lnkUpdate = New-FooterLink '' $script:githubUrl 'Fill'
$lnkUpdate.AutoSize = $false
$lnkUpdate.TextAlign = [System.Drawing.ContentAlignment]::TopCenter
$lnkUpdate.LinkColor = [System.Drawing.Color]::FromArgb(0, 102, 204)
$lnkUpdate.Font = New-Object System.Drawing.Font($lnkUpdate.Font, [System.Drawing.FontStyle]::Bold)
$lnkUpdate.Visible = $false
$footer.Controls.Add($lnkUpdate)
$lnkUpdate.BringToFront()   # Fill ocupa l'espai que deixen els altres dos

# Pregunta a GitHub quina és l'última versió. Només avisa: no baixa ni canvia res,
# i no s'hi envia res de l'usuari ni de les descàrregues. Si no hi ha xarxa, no diu res.
$script:latestReleaseApi = 'https://api.github.com/repos/losimo/CineOliva/releases/latest'
function Start-UpdateCheck {
    try {
        $wc = New-Object System.Net.WebClient
        $wc.Headers['User-Agent'] = "CineOliva/$script:AppVersion"
        $wc.Headers['Accept'] = 'application/vnd.github+json'
        $wc.Encoding = [System.Text.Encoding]::UTF8
        # Es crida des del fil de la finestra, així que la resposta torna a aquest mateix fil
        $wc.Add_DownloadStringCompleted({
            param($s, $e)
            try {
                if ($e.Error -or $e.Cancelled) { return }
                $j = $e.Result | ConvertFrom-Json
                $tag = [string]$j.tag_name; $page = [string]$j.html_url
                if (-not $page.StartsWith('https://github.com/losimo/CineOliva/')) { return }   # només pàgines del projecte
                if (Test-NewerVersion $tag $script:AppVersion) {
                    $v = $tag -replace '^[vV]', ''
                    $lnkUpdate.Text = "⬆ Versió nova $($v): baixa-la"
                    $lnkUpdate.Tag = $page
                    $lnkUpdate.Visible = $true
                    Write-Log "Hi ha una versió nova ($v): $page"
                }
            } catch { } finally { $s.Dispose() }
        })
        $wc.DownloadStringAsync([Uri]$script:latestReleaseApi)
    } catch { }
}

$bottom.Controls.Add($txtLog)
$bottom.Controls.Add($actions)
$bottom.Controls.Add($footer)
$txtLog.BringToFront()   # el registre ocupa l'espai entre els botons i el peu

$form.Controls.Add($grid)
$form.Controls.Add($top)
$form.Controls.Add($bottom)
$grid.BringToFront()   # perquè "Fill" ocupi només l'espai que deixen Top i Bottom

# ======================================================================
#  Esdeveniments
# ======================================================================
$script:ready = $false
$script:busy = $false
$script:setupWorker = $null
$script:dlWorker = $null
$script:titleWorker = $null

function Start-Setup {
    $script:ready = $false
    $btnRetry.Visible = $false
    $lblStatus.Text = 'Comprovant dependències...'
    $lblStatus.ForeColor = [System.Drawing.SystemColors]::ControlText
    $progress.Style = 'Marquee'
    $script:setupWorker = Start-Worker $setupScript @(, $sync)
}

# Els checkbox de DataGridView no es confirmen fins que surts de la cel·la: ho forcem
$grid.Add_CurrentCellDirtyStateChanged({
    if ($grid.IsCurrentCellDirty -and $grid.CurrentCell -is [System.Windows.Forms.DataGridViewCheckBoxCell]) {
        $grid.CommitEdit([System.Windows.Forms.DataGridViewDataErrorContexts]::Commit) | Out-Null
    }
})

# URL escrita o canviada a mà: la netegem i en busquem el títol
$grid.Add_CellEndEdit({
    param($s, $e)
    if ($grid.Columns[$e.ColumnIndex].Name -ne 'Url') { return }
    $row = $grid.Rows[$e.RowIndex]
    $url = "$($row.Cells['Url'].Value)".Trim()
    $clean = Get-CleanUrl $url
    if ($clean -ne $url) { $row.Cells['Url'].Value = $clean }
    Request-Title $row
})

# Fila nova escrita a mà: vídeo marcat per defecte
$grid.Add_DefaultValuesNeeded({
    param($s, $e)
    $e.Row.Cells['Video'].Value = $true
    $e.Row.Cells['Audio'].Value = $false
})

# Clic a la capçalera "Vídeo" o "Àudio": ho marca/desmarca tot en aquella columna
$grid.Add_ColumnHeaderMouseClick({
    param($s, $e)
    if ($script:busy) { return }
    $name = $grid.Columns[$e.ColumnIndex].Name
    if ($name -ne 'Video' -and $name -ne 'Audio') { return }
    $grid.EndEdit() | Out-Null
    $rows = Get-DataRows
    $anyOff = @($rows | Where-Object { -not (Test-Checked $_.Cells[$name].Value) }).Count -gt 0
    foreach ($r in $rows) { $r.Cells[$name].Value = $anyOff }
})

# Ctrl+V a la graella (si no s'està editant una cel·la) enganxa moltes URL de cop
$form.Add_KeyDown({
    param($s, $e)
    if ($e.Control -and $e.KeyCode -eq 'V' -and -not $grid.IsCurrentCellInEditMode -and -not $txtGlobal.Focused -and -not $script:busy) {
        $t = [System.Windows.Forms.Clipboard]::GetText()
        if ($t) { Add-Urls $t; $e.Handled = $true; $e.SuppressKeyPress = $true }
    }
})

$btnPaste.Add_Click({
    $t = [System.Windows.Forms.Clipboard]::GetText()
    if ($t) { Add-Urls $t } else { Write-Log 'El porta-retalls no té text.' }
})
$btnAll.Add_Click({ Set-AllChecks $true })
$btnNone.Add_Click({ Set-AllChecks $false })
$btnRemove.Add_Click({
    foreach ($r in @($grid.SelectedRows)) { if (-not $r.IsNewRow) { $grid.Rows.Remove($r) } }
})
$btnClear.Add_Click({ $grid.Rows.Clear() })

$btnBrowse.Add_Click({
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = 'Tria la carpeta on guardar les descàrregues'
    $dlg.SelectedPath = Get-DownloadsFolder
    if ($dlg.ShowDialog($form) -eq 'OK') { $txtGlobal.Text = $dlg.SelectedPath }
})

$btnOpen.Add_Click({
    $target = Resolve-TargetDir ''
    if (-not (Test-Path $target)) { $target = Get-DownloadsFolder }
    Start-Process explorer.exe -ArgumentList "`"$target`""
})

$btnRetry.Add_Click({ Start-Setup })

$btnDownload.Add_Click({
    try {
        $grid.EndEdit() | Out-Null
        $jobs = New-Object System.Collections.ArrayList
        foreach ($r in Get-DataRows) {
            $url = "$($r.Cells['Url'].Value)".Trim()
            if (-not $url) { continue }
            $clean = Get-CleanUrl $url
            if ($clean -ne $url) { $r.Cells['Url'].Value = $clean; $url = $clean }
            $v = Test-Checked $r.Cells['Video'].Value
            $a = Test-Checked $r.Cells['Audio'].Value
            if (-not ($v -or $a)) { $r.Cells['Estat'].Value = '— (cap opció marcada)'; continue }
            if ($url -notmatch '^https?://\S+$') { $r.Cells['Estat'].Value = '✖ URL no vàlida'; continue }
            $dir = Resolve-TargetDir "$($r.Cells['Carpeta'].Value)"
            $r.Cells['Estat'].Value = 'En cua'
            if ($v) { [void]$jobs.Add(@{ Row = $r.Index; Url = $url; Mode = 'video'; Dir = $dir }) }
            if ($a) { [void]$jobs.Add(@{ Row = $r.Index; Url = $url; Mode = 'audio'; Dir = $dir }) }
        }
        if ($jobs.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show($form, 'No hi ha res per descarregar. Enganxa alguna URL i marca Vídeo i/o Àudio.', 'Descarregador', 'OK', 'Information') | Out-Null
            return
        }
        $sync.Cancel = $false
        Set-Busy $true
        $lblStatus.Text = "Descarregant $($jobs.Count) element(s)..."
        Write-Log "=== Inici: $($jobs.Count) descàrrega(s) ==="
        $script:dlWorker = Start-Worker $downloadScript @($sync, $jobs.ToArray())
    } catch {
        Set-Busy $false
        [System.Windows.Forms.MessageBox]::Show($form, $_.Exception.Message, 'Error', 'OK', 'Error') | Out-Null
    }
})

function Stop-TitleWorker {
    $sync.Closing = $true
    $p = $sync.TitleProc
    if ($p) { try { $p.Kill() } catch {} }
}

function Stop-CurrentDownload {
    $sync.Cancel = $true
    $p = $sync.Proc
    if ($p) {
        # /T: també atura el ffmpeg que yt-dlp pugui haver obert
        try { Start-Process taskkill.exe -ArgumentList "/PID $($p.Id) /T /F" -WindowStyle Hidden } catch {}
    }
}
$btnCancel.Add_Click({ Stop-CurrentDownload; $lblStatus.Text = 'Cancel·lant...' })

$form.Add_FormClosing({
    param($s, $e)
    if ($script:busy) {
        $r = [System.Windows.Forms.MessageBox]::Show($form, 'Hi ha descàrregues en curs. Vols aturar-les i sortir?', 'Sortir', 'YesNo', 'Warning')
        if ($r -ne 'Yes') { $e.Cancel = $true; return }
        Stop-CurrentDownload
    }
})

# ---------- Rellotge que buida la cua de missatges dels fils (fil de la UI) ----------
$script:lastClipMark = $null
$clipTimer = New-Object System.Windows.Forms.Timer
$clipTimer.Interval = 800
$clipTimer.Add_Tick({
    $mark = Get-ClipboardMark
    if ($null -eq $script:lastClipMark -or $mark -eq $script:lastClipMark) { $script:lastClipMark = $mark; return }
    $script:lastClipMark = $mark
    if (-not $chkClip.Checked) { return }
    $t = $null
    try { $t = [System.Windows.Forms.Clipboard]::GetText() } catch { return }   # una altra app el té obert
    if ($t) { Add-CopiedText $t }
})
$chkClip.Add_CheckedChanged({ $script:lastClipMark = Get-ClipboardMark })   # el que ja hi havia no compta
$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 200
$timer.Add_Tick({
    $msg = $null
    while ($sync.Queue.TryDequeue([ref]$msg)) {
        switch ($msg.T) {
            'log' { Write-Log $msg.Text }
            'row' {
                if ($msg.Row -lt $grid.Rows.Count) { $grid.Rows[$msg.Row].Cells['Estat'].Value = $msg.Text }
            }
            'title' {
                foreach ($r in Get-DataRows) {
                    if ($r.Tag -eq $msg.Id) { $r.Cells['Titol'].Value = $msg.Text; $r.Cells['Titol'].ToolTipText = $msg.Text; break }
                }
            }
            'titlesdone' {
                Stop-Worker $script:titleWorker; $script:titleWorker = $null
                Start-TitleWorker   # per si n'han arribat de nous mentre acabava
            }
            'ready' {
                Stop-Worker $script:setupWorker; $script:setupWorker = $null
                $script:ready = $true
                $progress.Style = 'Blocks'; $progress.Value = 0
                $lblStatus.Text = '✔ Tot a punt. Enganxa URL i clica Descarregar.'
                $lblStatus.ForeColor = [System.Drawing.Color]::DarkGreen
                $btnDownload.Enabled = -not $script:busy
                Start-TitleWorker   # títols demanats abans que yt-dlp estigués a punt
            }
            'fail' {
                Stop-Worker $script:setupWorker; $script:setupWorker = $null
                $progress.Style = 'Blocks'; $progress.Value = 0
                $lblStatus.Text = '✖ Falten dependències (mira el registre)'
                $lblStatus.ForeColor = [System.Drawing.Color]::DarkRed
                $btnRetry.Visible = $true
                [System.Windows.Forms.MessageBox]::Show($form, $msg.Text, 'No s''han pogut preparar les dependències', 'OK', 'Error') | Out-Null
            }
            'done' {
                Stop-Worker $script:dlWorker; $script:dlWorker = $null
                Set-Busy $false
                $txt = "Acabat: $($msg.Ok) correcte(s), $($msg.Bad) error(s)."
                if ($sync.Cancel) { $txt = "Cancel·lat. $($msg.Ok) correcte(s) abans d'aturar." }
                $lblStatus.Text = $txt
                $lblStatus.ForeColor = [System.Drawing.SystemColors]::ControlText
                Write-Log "=== $txt ==="
            }
        }
    }
})

$form.Add_Shown({
    Write-Log "Les descàrregues es guarden a: $(Get-DownloadsFolder)"
    # Errors que no han aturat l'arrencada però que cal saber (per diagnosticar)
    foreach ($m in $script:startupErrors) { Write-Log "AVÍS: $m" }
    if ($script:clipSeqError) { Write-Log "AVÍS: $script:clipSeqError" }
    foreach ($er in @($Error)) {
        $line = ''
        if ($er.InvocationInfo) { $line = " (línia $($er.InvocationInfo.ScriptLineNumber))" }
        Write-Log "AVÍS$line : $($er.Exception.Message)"
    }
    Write-Log "PowerShell $($PSVersionTable.PSVersion) · .NET $([Environment]::Version) · Windows $([Environment]::OSVersion.Version)"
    $timer.Start()
    $script:lastClipMark = Get-ClipboardMark   # el que ja hi havia abans d'obrir no compta
    $clipTimer.Start()
    Start-Setup
    Start-UpdateCheck
})

try {
    [void]$form.ShowDialog()
} catch {
    [System.Windows.Forms.MessageBox]::Show("Error inesperat:`r`n$($_.Exception.Message)", 'Descarregador', 'OK', 'Error') | Out-Null
} finally {
    $timer.Stop()
    $clipTimer.Stop()
    Stop-TitleWorker
    Stop-CurrentDownload
}
