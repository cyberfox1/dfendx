@echo off
REM Build .\Lang\English.chm and .\Lang\German.chm from Help\ using Free Pascal chmcmd.
REM Includes full [MAP] + [ALIAS] so Application.HelpCommand(HELP_CONTEXT, id) works.
REM Called by BuildInstallers(x86|x64).bat before makensis.
REM Requires: chmcmd.exe (PATH, CHMCMD env, or same FPC bin as test\runTests.bat).
REM Requires: pwsh (PowerShell 7+).

setlocal EnableExtensions
cd /d "%~dp0"

REM Same FPC bin as test\runTests.bat (interactive shells often lack this on PATH)
if exist "C:\Program Files (x86)\HTML Help Workshop\hhc.exe" (
  set "PATH=C:\Program Files (x86)\HTML Help Workshop\;%PATH%"
)
if defined HHC (
  if exist "%HHC%" (
    for %%I in ("%HHC%") do set "PATH=%%~dpI;%PATH%"
  )
)

where hhc >nul 2>&1
if errorlevel 1 (
  where hhc.exe >nul 2>&1
  if errorlevel 1 (
    echo ERROR: hhc.exe not found.
    echo Install HTML Help Workshop at C:\Program Files ^(x86^)\HTML Help Workshop\ or set HHC.
    exit /b 1
  )
)

where pwsh >nul 2>&1
if errorlevel 1 (
  echo ERROR: pwsh.exe not found on PATH.
  echo Install PowerShell 7+ ^(pwsh^) or put pwsh.exe on PATH, then re-run.
  exit /b 1
)

pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0BuildHelp.ps1" -RepoRoot "%~dp0.."
if errorlevel 1 exit /b 1
exit /b 0
