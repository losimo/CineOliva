# Cada text ha d'arribar sencer i igual al programa, com un sol argument.
# .NET separa ProcessStartInfo.Arguments amb les regles de Windows també a Mac i Linux.
$casos = @(
  'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
  'https://example.com/a\',
  'https://example.com/a\\',
  'https://example.com/\"--exec',
  'https://example.com/a"b',
  'https://example.com/a\\"b',
  'D:\Vídeos amb espais\Concerts',
  'C:\Users\Nom\Downloads\',
  'node:C:\Program Files\nodejs\node.exe',
  '%(title)s.%(ext)s',
  ''
)
$ok = 0
foreach ($c in $casos) {
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = '/usr/bin/printf'
  $psi.Arguments = (Q '[%s]') + ' ' + (Q $c)
  $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true
  $p = [System.Diagnostics.Process]::Start($psi); $out = $p.StandardOutput.ReadToEnd(); $p.WaitForExit()
  if ($out -ceq "[$c]") { $ok++ } else { "FALLA: $c`n   arriba: $out`n   línia:  $($psi.Arguments)" }
}
"$ok de $($casos.Count) proves correctes"
