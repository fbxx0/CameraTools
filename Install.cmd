@echo off
setlocal
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install.ps1" %*
if not "%errorlevel%"=="0" (
    echo.
    echo Installation failed. See INSTALLATION.txt for manual installation.
    pause
    exit /b 1
)
echo.
pause
