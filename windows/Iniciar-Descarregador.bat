@echo off
rem SPDX-License-Identifier: GPL-3.0-or-later
rem Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
rem ---------------------------------------------------------------
rem  Llanca el Descarregador de videos.
rem  -ExecutionPolicy Bypass nomes afecta aquesta execucio: evita
rem  lerror "la ejecucion de scripts esta deshabilitada" sense
rem  canviar res del sistema. -STA es necessari per a WinForms.
rem  Per veure errors, executa:  Iniciar-Descarregador.bat debug
rem ---------------------------------------------------------------
cd /d "%~dp0"
if not exist "%~dp0DescarregadorVideos.ps1" (
  echo No es troba DescarregadorVideos.ps1 a la mateixa carpeta.
  pause
  exit /b 1
)
if /i "%~1"=="debug" (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0DescarregadorVideos.ps1"
  pause
  exit /b
)
start "" powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File "%~dp0DescarregadorVideos.ps1"
