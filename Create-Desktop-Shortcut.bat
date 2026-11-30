@echo off
setlocal
cd /d "%~dp0"
echo ========================================================
echo  NextTest Desktop Shortcut Creator
echo ========================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Create-Desktop-Shortcut.ps1"
if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] Could not create desktop shortcut.
    pause
    exit /b %ERRORLEVEL%
)
echo.
echo Desktop shortcut created successfully!
pause
