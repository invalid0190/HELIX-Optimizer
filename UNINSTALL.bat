@echo off
title HELIX Optimizer - Uninstall
color 0C
setlocal EnableDelayedExpansion

echo.
echo  ============================================================
echo       HELIX OPTIMIZER - UNINSTALL
echo  ============================================================
echo.
echo   This will remove all optimizer settings and restore originals.
echo.
pause

REM === Auto-detect ===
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
echo  [!] HELIX not found. Enter path:
set /p HELIX="  Path: "
set "HELIX=!HELIX:"=!"
if not exist "!HELIX!\SandboxGame.exe" (
    echo  [ERROR] Invalid path.
    pause
    exit /b 1
)

:found
set "CFG=!HELIX!\SandboxGame\Saved\Config\Windows"
echo.
echo  [OK] HELIX: !HELIX!
echo.
echo  Removing optimizer...

if exist "!CFG!\Engine.ini" del "!CFG!\Engine.ini"
if exist "!CFG!\Game.ini" del "!CFG!\Game.ini"
if exist "!CFG!\GameUserSettings.ini" del "!CFG!\GameUserSettings.ini"

REM Restore backups
if exist "!CFG!\Engine.ini.backup" ren "!CFG!\Engine.ini.backup" "Engine.ini"
if exist "!CFG!\Game.ini.backup" ren "!CFG!\Game.ini.backup" "Game.ini"
if exist "!CFG!\GameUserSettings.ini.backup" ren "!CFG!\GameUserSettings.ini.backup" "GameUserSettings.ini"

if exist "!HELIX!\HELIX-Optimizer-UNINSTALL.bat" del "!HELIX!\HELIX-Optimizer-UNINSTALL.bat"

echo.
echo  [DONE] Optimizer removed. Original settings restored.
echo  Launch HELIX from Steam normally.
echo.
pause
endlocal
