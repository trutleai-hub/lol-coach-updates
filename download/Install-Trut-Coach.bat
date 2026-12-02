@echo off
setlocal
title Trut Coach installer
cls
echo.
echo   Trut Coach 0.1.66 - installer
echo   ----------------------------------
echo.
rem Plain Windows tools only (curl, tar, robocopy): no PowerShell, no hidden code. Antivirus flags
rem installers that run scripts. Start menu + desktop shortcuts are made by the app itself (--installed).

set "LC_URL=https://github.com/trutleai-hub/lol-coach-updates/releases/download/install/Trut-Coach.zip"

rem Where: an existing Trut Coach (update it in place, keeps your games), else AppData\Local\Programs.
rem Also finds a copy from before the rename (folder "LoL Coach" with LoL Coach.exe).
set "DIR="
for %%D in ("%LOCALAPPDATA%\Programs\Trut Coach" "%USERPROFILE%\Documents\Trut Coach" "%USERPROFILE%\Desktop\Trut Coach" "%USERPROFILE%\Downloads\Trut Coach" "%LOCALAPPDATA%\Programs\LoL Coach" "%USERPROFILE%\Documents\LoL Coach" "%USERPROFILE%\Desktop\LoL Coach" "%USERPROFILE%\Downloads\LoL Coach" "%USERPROFILE%\Downloads\LoL Coach\LoL Coach") do (
  if not defined DIR if exist "%%~D\Trut Coach.exe" set "DIR=%%~D"
  if not defined DIR if exist "%%~D\LoL Coach.exe" set "DIR=%%~D"
)
if defined DIR (echo   Updating %DIR% ^(your games and settings stay^)) else (
  set "DIR=%LOCALAPPDATA%\Programs\Trut Coach"
  echo   Installing to %LOCALAPPDATA%\Programs\Trut Coach
)

set "CURL=%SystemRoot%\System32\curl.exe"
set "TAR=%SystemRoot%\System32\tar.exe"
if not exist "%CURL%" goto :oldwin
if not exist "%TAR%" goto :oldwin

set "TMPD=%TEMP%\trutcoach-install-%RANDOM%%RANDOM%"
mkdir "%TMPD%\app" || goto :fail

echo   Downloading (about 160 MB)...
echo.
"%CURL%" -L --fail --progress-bar --retry 3 -o "%TMPD%\app.zip" "%LC_URL%" || goto :faildl
echo.

echo   Unpacking...
"%TAR%" -xf "%TMPD%\app.zip" -C "%TMPD%\app" || goto :failtmp
if not exist "%TMPD%\app\Trut Coach.exe" goto :failtmp

rem Close a running Trut Coach (or LoL Coach), then copy (the data folder is never touched)
taskkill /IM "Trut Coach.exe" /F >nul 2>&1
taskkill /IM "LoL Coach.exe" /F >nul 2>&1
timeout /t 2 /nobreak >nul
echo   Installing...
if exist "%DIR%\resources\app.asar.unpacked" rd /s /q "%DIR%\resources\app.asar.unpacked"
robocopy "%TMPD%\app" "%DIR%" /E /XD data /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto :failtmp
if exist "%DIR%\Uninstall LoL Coach.exe" del /f /q "%DIR%\Uninstall LoL Coach.exe" >nul 2>&1
rem Old name: the app is Trut Coach.exe now (its start replaces the old LoL Coach shortcuts)
if exist "%DIR%\LoL Coach.exe" del /f /q "%DIR%\LoL Coach.exe" >nul 2>&1
rd /s /q "%TMPD%" >nul 2>&1

start "" "%DIR%\Trut Coach.exe" --installed
echo.
echo   Done. Trut Coach is running - look for the gold icon in the tray
echo   (bottom right, click the ^^ arrow if you don't see it).
echo   It's in the Start menu and on the desktop too.
echo.
echo   This window closes by itself...
timeout /t 6 /nobreak >nul
exit /b 0

:oldwin
echo   This Windows is too old for the installer (needs Windows 10 or 11).
echo   Download the Trut Coach zip from the same page, unzip it and start Trut Coach.exe.
goto :end

:faildl
echo.
echo   Download failed. Check your internet connection and try again.
goto :cleanup

:failtmp
echo.
echo   Something went wrong while installing. Your games and settings are untouched.
echo   Send a screenshot of this window to whoever gave you Trut Coach.
:cleanup
rd /s /q "%TMPD%" >nul 2>&1
goto :end

:fail
echo.
echo   Something went wrong. Your games and settings are untouched.
:end
echo.
pause
exit /b 1
