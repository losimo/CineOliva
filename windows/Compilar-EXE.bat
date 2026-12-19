@echo off
rem SPDX-License-Identifier: GPL-3.0-or-later
rem Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
rem ---------------------------------------------------------------
rem  Compila DescarregadorVideos.exe amb el compilador de C# que ve
rem  amb .NET Framework 4.8 (inclos a Windows 11). No cal instal.lar res.
rem ---------------------------------------------------------------
setlocal
cd /d "%~dp0"

set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if not exist "%CSC%" (
  echo [ERROR] No es troba csc.exe de .NET Framework 4.8.
  echo Activa-ho a: Tecla Windows ^> "Activar o desactivar caracteristiques de Windows" ^> .NET Framework 4.8
  goto :fail
)

set "SMA="
for /f "delims=" %%F in ('dir /b /s "%WINDIR%\Microsoft.NET\assembly\GAC_MSIL\System.Management.Automation\System.Management.Automation.dll" 2^>nul') do set "SMA=%%F"
if not defined SMA (
  echo [ERROR] No es troba System.Management.Automation.dll ^(Windows PowerShell 5.1^).
  goto :fail
)

for %%X in (DescarregadorVideos.ps1 exe\Launcher.cs exe\app.manifest exe\icona.ico) do (
  if not exist "%%X" ( echo [ERROR] Falta el fitxer %%X & goto :fail )
)

echo Compilant DescarregadorVideos.exe ...
"%CSC%" /nologo /codepage:65001 /target:winexe /optimize+ /out:"DescarregadorVideos.exe" ^
  /win32icon:"exe\icona.ico" /win32manifest:"exe\app.manifest" ^
  /resource:"DescarregadorVideos.ps1",DescarregadorVideos.ps1 ^
  /reference:"%SMA%" /reference:System.Windows.Forms.dll /reference:System.Core.dll ^
  "exe\Launcher.cs"
if errorlevel 1 goto :fail

echo.
echo [OK] Creat: %~dp0DescarregadorVideos.exe
echo Lexecutable ja porta lscript a dins: el pots copiar sol on vulguis.
echo Si modifiques DescarregadorVideos.ps1, torna a executar aquest fitxer.
pause
exit /b 0

:fail
echo.
echo No sha pogut crear lexecutable. Copia el text daquesta finestra i envial.
pause
exit /b 1
