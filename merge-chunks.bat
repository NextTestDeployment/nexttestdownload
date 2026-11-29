@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
set "VERSION=1.0.2"
if exist "%~dp0version.v" set /p VERSION=<"%~dp0version.v"
set "VERSION=!VERSION: =!"
set "TARGET_JAR=%~dp0nexttest-desktop-v!VERSION!.jar"
set "ALIAS_JAR=%~dp0nexttest-desktop.jar"

echo [INFO] Assembling NextTest binary from chunks using native Windows copy...
if exist "%~dp0chunks\nexttest-desktop-v!VERSION!.part01" (
    copy /b "%~dp0chunks\nexttest-desktop-v!VERSION!.part*" "!TARGET_JAR!" >nul
) else if exist "%~dp0chunks\nexttest-desktop-*.part01" (
    copy /b "%~dp0chunks\nexttest-desktop-*.part*" "!TARGET_JAR!" >nul
)
if exist "!TARGET_JAR!" (
    copy /y "!TARGET_JAR!" "!ALIAS_JAR!" >nul
    echo [INFO] Successfully assembled NextTest binary: !TARGET_JAR!
) else (
    echo [ERROR] Failed to find chunks in %~dp0chunks\
)
