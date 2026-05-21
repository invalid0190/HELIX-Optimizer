@echo off
title HELIX Optimizer v1.0 - Install
color 0B
setlocal EnableDelayedExpansion

echo.
echo  ============================================================
echo       HELIX OPTIMIZER v1.0 - Performance Fix
echo  ============================================================
echo.
echo   Fixes lag, low FPS, freezing, and long loading times.
echo   Auto-detects your HELIX install on any drive.
echo.
echo   - No game files modified (only user config)
echo   - No ban risk (officially allowed by HELIX team)
echo   - One-click uninstall available
echo.
pause

REM === Auto-detect HELIX on ALL drives ===
set "HELIX="
for %%D in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist "%%D:\SteamLibrary\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\SteamLibrary\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Program Files (x86)\Steam\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Program Files (x86)\Steam\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Program Files\Steam\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Program Files\Steam\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Steam\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Steam\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Games\Steam\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Games\Steam\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Games\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Games\HELIX"
        goto :found
    )
    if exist "%%D:\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\steamapps\common\HELIX"
        goto :found
    )
    if exist "%%D:\Steam Library\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=%%D:\Steam Library\steamapps\common\HELIX"
        goto :found
    )
)

REM === Manual input if not found ===
echo.
echo  [!] HELIX not found automatically.
echo.
echo  Paste your HELIX game folder path below
echo  (the folder containing SandboxGame.exe):
echo.
set /p HELIX="  Path: "
set "HELIX=!HELIX:"=!"
if not exist "!HELIX!\SandboxGame.exe" (
    if exist "!HELIX!\steamapps\common\HELIX\SandboxGame.exe" (
        set "HELIX=!HELIX!\steamapps\common\HELIX"
        goto :found
    )
    echo.
    echo  [ERROR] SandboxGame.exe not found at that path.
    pause
    exit /b 1
)

:found
echo.
echo  [OK] HELIX found: !HELIX!

set "CFG=!HELIX!\SandboxGame\Saved\Config\Windows"
if not exist "!CFG!" mkdir "!CFG!"

REM === Backup ===
echo.
echo  [1/3] Backing up current settings...
if exist "!CFG!\Engine.ini" copy /Y "!CFG!\Engine.ini" "!CFG!\Engine.ini.backup" >nul 2>nul
if exist "!CFG!\Game.ini" copy /Y "!CFG!\Game.ini" "!CFG!\Game.ini.backup" >nul 2>nul
if exist "!CFG!\GameUserSettings.ini" copy /Y "!CFG!\GameUserSettings.ini" "!CFG!\GameUserSettings.ini.backup" >nul 2>nul
echo  [OK] Backup saved (*.backup files)

REM === Install ===
echo  [2/3] Installing optimized configs...
copy /Y "%~dp0Config\Engine.ini" "!CFG!\Engine.ini" >nul
if errorlevel 1 (
    echo  [ERROR] Failed to copy. Try running as Administrator.
    pause
    exit /b 1
)
copy /Y "%~dp0Config\Game.ini" "!CFG!\Game.ini" >nul
copy /Y "%~dp0Config\GameUserSettings.ini" "!CFG!\GameUserSettings.ini" >nul
echo  [OK] Config files installed

REM === Uninstaller ===
echo  [3/3] Placing uninstaller...
copy /Y "%~dp0UNINSTALL.bat" "!HELIX!\HELIX-Optimizer-UNINSTALL.bat" >nul
echo  [OK] Uninstaller placed in HELIX folder

echo.
echo  ============================================================
echo       INSTALL COMPLETE
echo  ============================================================
echo.
echo   HOW TO PLAY:
echo     1. Open Steam and launch HELIX normally
echo     2. First launch = slow (shader cache building, one time)
echo     3. Second launch onwards = smooth
echo.
echo   CHECK FPS IN-GAME:
echo     Press ~ (tilde) then type: stat fps
echo.
echo   UNINSTALL:
echo     Run "HELIX-Optimizer-UNINSTALL.bat" in your HELIX folder
echo.
pause
endlocal
