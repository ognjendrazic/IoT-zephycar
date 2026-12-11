@echo off
rem Build, flash, and open the serial monitor.
rem If the board does not enter download mode automatically:
rem   hold BOOT, press RESET, release BOOT, then run this script.
rem Usage: run.bat [monitor options, e.g. -p COM4]
rem Optional env overrides: BOARD, BUILD_DIR, BUILD_OPTIONS
setlocal

if not defined BUILD_DIR set BUILD_DIR=build
if not defined BOARD set BOARD=adafruit_feather_esp32s3/esp32s3/procpu

cd /d "%~dp0"

where west >nul 2>nul
if errorlevel 1 (
    if defined ZEPHYR_VENV if exist "%ZEPHYR_VENV%\Scripts\activate.bat" (
        call "%ZEPHYR_VENV%\Scripts\activate.bat" || exit /b 1
    ) else (
        echo Error: 'west' not found in PATH. Activate your Zephyr environment first. 1>&2
        exit /b 1
    )
)

west build -p auto -d "%BUILD_DIR%" -b "%BOARD%" . %BUILD_OPTIONS% || exit /b 1
west flash -d "%BUILD_DIR%" || exit /b 1
echo Flashed. Press RESET on the board if it stays in download mode.
west espressif monitor %*
