@echo off
rem ================================================================
rem start-vodka20.cmd — GTA 6 with Vodka20 (1080p Series S) — NO Mods
rem ================================================================
rem Starts vodka.exe directly (not the launcher) with the Series S 1080p preset.
rem Frame Generation is toggleable (in the launcher UI), limited to 2x via LARP_DLSS_FG_MAX=1.
rem Savegames + settings are stored persistently at %USERPROFILE%\AppData\Roaming\app.skuza.vodka\data\7952987A
rem
rem IMPORTANT: Before the first launch, adjust the path to the game executable on line 29!
rem (replace PATH_TO_GAME with your actual path, e.g. I:\Games\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe)

set "CHECKOUT_DIR=%USERPROFILE%\Downloads\vodka-rtx20series-main"

pushd "%CHECKOUT_DIR%"

rem 1080p Series S Preset
set "LARP_RESOLUTION=1920x1080"
set "LARP_UPSCALER_SCALE=quality"

rem Savegames + Settings (Vodka's Roaming data directory; Vodka automatically appends \saves)
set "LARP_DATA_DIR=%USERPROFILE%\AppData\Roaming\app.skuza.vodka\data\7952987A"

rem Frame Generation: on by default (toggleable in the launcher),
rem LARP_DLSS_FG_MAX=1 limits FG to 2x instead of 4x (helpful on Turing).
set "LARP_DLSS_FG_MAX=1"
set "LARP_REFLEX_ALLOW_DLSSFG_OFF=1"

rem Start the Vodka boot build directly (Series S 1080p, FG toggleable, saves)
rem Working Directory = install folder (for DLLs like SDL3.dll, xinput1_4.dll)
rem Game Executable: ENTER YOUR PATH HERE
start /D "%LOCALAPPDATA%\VODKA" "" "vodka.exe" run "PATH_TO_GAME\game_scarlett_master.exe" --execute --console series-s

popd
exit /b