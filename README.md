# IoT-zephycar (Zephyr RTOS)

A standalone Zephyr RTOS project configured for the **Adafruit Feather ESP32-S3 TFT** (`adafruit_feather_esp32s3_tft/esp32s3/procpu`). It builds, flashes, monitors, and debugs from outside the West workspace using the global `west` wrapper.

## Project Structure

```text
IoT-zephycar/
├── CMakeLists.txt           # Zephyr application CMake configuration
├── prj.conf                 # Kconfig options (serial, console, printk)
├── src/
│   └── main.c               # Application entry point (periodic serial Hello World)
└── .vscode/
    ├── c_cpp_properties.json # IntelliSense (Xtensa GCC + compile_commands.json)
    ├── launch.json           # F5 hardware debugging via OpenOCD + GDB
    ├── settings.json         # Workspace settings (disables CMake Tools auto-configure)
    └── tasks.json            # West build, flash, monitor, menuconfig, and debug tasks
```

## Prerequisites

This template relies on the PC-wide West setup:
- **West workspace:** `~/zephyr-esp32s3` (default board and OpenOCD aliases configured in `.west/config`)
- **Global `west` wrapper:** `~/.local/bin/west` (sets `ZEPHYR_BASE` and uses `~/zephyr-esp32s3/.venv/bin` automatically)
- **Zephyr SDK:** `~/zephyr-sdk-1.0.1`

No virtual environment activation or `zephyr-env.sh` sourcing is required.

## CLI Usage

```bash
# Build (uses default board from ~/zephyr-esp32s3/.west/config)
west build

# Clean / pristine build (use after changing board, Kconfig, or devicetree)
west build -p always

# Flash to ESP32-S3
west flash

# Open serial monitor (Ctrl+] to exit)
west espressif monitor

# Configure Kconfig options interactively
west build -t menuconfig
```

> **Note:** If the board does not enter download mode automatically when flashing, hold **BOOT**, press **RESET**, release **BOOT**, run `west flash`, and press **RESET** afterward.

## VS Code Usage

Open the project folder in VS Code:

```bash
code ~/Projects/RTOS/IoT-zephycar
```

- **Build:** `Ctrl+Shift+B` (`West: Build`)
- **Run Tasks:** `Ctrl+Shift+P` → **Tasks: Run Task**
  - `West: Build` / `West: Pristine Build`
  - `West: Flash`
  - `West: Serial Monitor`
  - `West: Build, Flash & Monitor`
  - `West: Menuconfig`
  - `West: OpenOCD Debug Server`
- **Hardware Debugging:** Press `F5` (`Zephyr: Debug ESP32-S3 (OpenOCD)`). This automatically starts `west debugserver`, connects `xtensa-espressif_esp32s3_zephyr-elf-gdb`, resets the target, and breaks at `main`.
- **IntelliSense:** Driven by `build/compile_commands.json` (generated automatically on `west build`).

## Creating a New Project from This Template

1. Copy this directory to a new project folder under `~/Projects/RTOS/`:
   ```bash
   cp -r ~/Projects/RTOS/hello_world ~/Projects/RTOS/my_project
   rm -rf ~/Projects/RTOS/my_project/build
   ```
2. Update `project(...)` in `CMakeLists.txt` to match your new project name.
3. Run `west build` (or `Ctrl+Shift+B` in VS Code) to generate `build/compile_commands.json` for IntelliSense.
