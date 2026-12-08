@echo off
setlocal

cd /d "%USERPROFILE%" || exit /b 1

set "KOMOREBIC=%ProgramFiles%\komorebi\bin\komorebic.exe"
set "CONFIG=%~dp0komorebi.json"

if not exist "%CONFIG%" (
    echo Config not found: %CONFIG%
    exit /b 1
)

if /i "%~1"=="--restart" (
    if exist "%KOMOREBIC%" (
        "%KOMOREBIC%" stop --whkd
    ) else (
        komorebic stop --whkd
    )
    if errorlevel 1 exit /b %errorlevel%
)

if exist "%KOMOREBIC%" (
    "%KOMOREBIC%" start --config "%CONFIG%" --whkd
) else (
    komorebic start --config "%CONFIG%" --whkd
)
