@echo off
setlocal

cd /d "%USERPROFILE%" || exit /b 1
call "%USERPROFILE%\start-komorebi.cmd"
if errorlevel 1 exit /b %errorlevel%

set "YASB=%ProgramFiles%\YASB\yasb.exe"
if not exist "%YASB%" (
    echo YASB not found: %YASB%
    exit /b 1
)

start "" "%YASB%"
