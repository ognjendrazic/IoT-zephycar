#!/usr/bin/env bash
# Build, flash, and open the serial monitor.
# If the board does not enter download mode automatically:
#   hold BOOT, press RESET, release BOOT, then run this script.
# Usage: ./run.sh [monitor options, e.g. -p /dev/ttyACM0]
# Optional env overrides: BOARD, BUILD_DIR, BUILD_OPTIONS
set -e

BUILD_DIR=${BUILD_DIR:-build}
BOARD=${BOARD:-adafruit_feather_esp32s3/esp32s3/procpu}

cd "$(dirname "$0")"

if ! command -v west >/dev/null 2>&1; then
    if [ -n "${ZEPHYR_VENV:-}" ] && [ -f "$ZEPHYR_VENV/bin/activate" ]; then
        # shellcheck disable=SC1091
        source "$ZEPHYR_VENV/bin/activate"
    else
        echo "Error: 'west' not found in PATH. Activate your Zephyr environment first." >&2
        exit 1
    fi
fi

# shellcheck disable=SC2086
west build -p auto -d "$BUILD_DIR" -b "$BOARD" . $BUILD_OPTIONS
west flash -d "$BUILD_DIR"
echo "Flashed. Press RESET on the board if it stays in download mode."
west espressif monitor "$@"
