@echo off
setlocal
title LoL Coach installer
cls
echo.
echo   LoL Coach 0.1.37 - installer
echo   ---------------------------------
echo.

set "LC_SELF=%~f0"
set "LC_VERSION=0.1.37"
set "LC_URL=https://github.com/trutleai-hub/lol-coach-updates/releases/download/install/LoL-Coach-0.1.37.zip"
set "LC_SHA=86187700a00a722bd3d1a33047119a1762e9502c821c3f253339592adc6330cc"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$t = [IO.File]::ReadAllText($env:LC_SELF); $m = '::PS' + 'CODE::'; iex $t.Split([string[]]@($m), [StringSplitOptions]::None)[1]"
if errorlevel 1 goto :fail
echo.
echo   Done. LoL Coach is running - look for the gold icon in the tray
echo   (bottom right, click the ^^ arrow if you don't see it).
echo.
echo   This window closes by itself...
timeout /t 6 /nobreak >nul
exit /b 0

:fail
echo.
echo   Something went wrong. Your games and settings are untouched.
echo   Send a screenshot of this window to whoever gave you LoL Coach.
echo.
pause
exit /b 1

::PSCODE::
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
function Say($s) { Write-Host ('   ' + $s) }
$tmp = $null
try {
  # Where: an existing LoL Coach (update it in place, keeps your games), else AppData\Local\Programs
  $dir = $null
  foreach ($d in @(
      [IO.Path]::Combine($env:LOCALAPPDATA, 'Programs', 'LoL Coach'),
      [IO.Path]::Combine([Environment]::GetFolderPath('MyDocuments'), 'LoL Coach'),
      [IO.Path]::Combine($env:USERPROFILE, 'Documents', 'LoL Coach'),
      [IO.Path]::Combine($env:USERPROFILE, 'Desktop', 'LoL Coach'),
      [IO.Path]::Combine($env:USERPROFILE, 'Downloads', 'LoL Coach'),
      [IO.Path]::Combine($env:USERPROFILE, 'Downloads', 'LoL Coach', 'LoL Coach'))) {
    if (Test-Path -LiteralPath ([IO.Path]::Combine($d, 'LoL Coach.exe'))) { $dir = $d; break }
  }
  $fresh = -not $dir
  if ($fresh) { $dir = [IO.Path]::Combine($env:LOCALAPPDATA, 'Programs', 'LoL Coach') }
  if ($fresh) { Say "Installing to $dir" } else { Say "Updating $dir (your games and settings stay)" }

  # 1. Download (curl.exe ships with Windows 10/11 and shows a progress bar)
  $tmp = [IO.Path]::Combine([IO.Path]::GetTempPath(), 'lolcoach-install-' + [guid]::NewGuid())
  New-Item -ItemType Directory -Path $tmp | Out-Null
  $zip = [IO.Path]::Combine($tmp, 'app.zip')
  Say 'Downloading (about 160 MB)...'
  Write-Host ''
  $curl = [IO.Path]::Combine($env:SystemRoot, 'System32', 'curl.exe')
  if (Test-Path -LiteralPath $curl) {
    & $curl -L --fail --progress-bar --retry 3 -o $zip $env:LC_URL
    if ($LASTEXITCODE -ne 0) { throw 'Download failed. Check your internet connection and try again.' }
  } else {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    (New-Object Net.WebClient).DownloadFile($env:LC_URL, $zip)
  }
  Write-Host ''

  # 2. Check it is exactly the file that was published
  Say 'Checking the download...'
  $hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLower()
  if ($hash -ne $env:LC_SHA.ToLower()) { throw 'The download is damaged or not the right file. Try again.' }

  # 3. Unpack into a temp folder first, so a failure never leaves a half-installed app
  Say 'Unpacking...'
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $out = [IO.Path]::Combine($tmp, 'app')
  [IO.Compression.ZipFile]::ExtractToDirectory($zip, $out)
  if (-not (Test-Path -LiteralPath ([IO.Path]::Combine($out, 'LoL Coach.exe')))) { throw 'The download has no LoL Coach.exe in it.' }

  # 4. Close a running LoL Coach, then copy (the data folder is never touched)
  Get-Process -Name 'LoL Coach' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
  Start-Sleep -Seconds 2
  Say 'Installing...'
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $unpacked = [IO.Path]::Combine($dir, 'resources', 'app.asar.unpacked')
  if (Test-Path -LiteralPath $unpacked) { Remove-Item -LiteralPath $unpacked -Recurse -Force }
  Get-ChildItem -LiteralPath $out | Where-Object { $_.Name -ne 'data' } | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $dir -Recurse -Force
  }
  $oldUninstall = [IO.Path]::Combine($dir, 'Uninstall LoL Coach.exe')
  if (Test-Path -LiteralPath $oldUninstall) { Remove-Item -LiteralPath $oldUninstall -Force -ErrorAction SilentlyContinue }

  # 5. Shortcuts: Start menu + desktop
  $exe = [IO.Path]::Combine($dir, 'LoL Coach.exe')
  $sh = New-Object -ComObject WScript.Shell
  foreach ($lnk in @(
      [IO.Path]::Combine([Environment]::GetFolderPath('Programs'), 'LoL Coach.lnk'),
      [IO.Path]::Combine([Environment]::GetFolderPath('Desktop'), 'LoL Coach.lnk'))) {
    $s = $sh.CreateShortcut($lnk)
    $s.TargetPath = $exe
    $s.WorkingDirectory = $dir
    $s.IconLocation = "$exe,0"
    $s.Description = 'LoL Coach'
    $s.Save()
  }
  Say 'Added LoL Coach to the Start menu and the desktop.'

  # 6. Clean up and start it (through Explorer, so it isn't tied to this window)
  Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
  $tmp = $null
  Start-Process explorer.exe -ArgumentList ('"' + $exe + '"')
  exit 0
} catch {
  Write-Host ''
  Say ('Error: ' + $_.Exception.Message)
  if ($tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
  exit 1
}
::PSCODE::
