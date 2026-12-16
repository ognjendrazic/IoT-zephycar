# IoT-zephycar

Early-stage IoT RC vehicle project built on the **Adafruit ESP32-S3 Feather** running **Zephyr RTOS**.

## Documentation

- [Architecture Plan](docs/architecture/architecture-plan.md) — Scope, systems, chassis and open decisions for the 4WD RC car
- [Hardware Inventory](docs/hardware/inventory.md) — Received components and pending deliveries
- [Parts Research](docs/hardware/parts-research.md) — Specs and datasheets for each part
- [Project Ideas](docs/ideas/projects.md) — Candidate RC builds and engineering notes

## Prerequisites

- [Zephyr RTOS](https://docs.zephyrproject.org/latest/develop/getting_started/index.html) workspace (`west`) with Espressif blobs (`west blobs fetch hal_espressif`)
- Zephyr SDK with the `xtensa-espressif_esp32s3_zephyr-elf` toolchain
- Activated Zephyr environment (`source <zephyr-workspace>/.venv/bin/activate` and `source <zephyr-workspace>/zephyr/zephyr-env.sh`, unless using a global `west` wrapper)

## Build & Flash

```bash
west build -b adafruit_feather_esp32s3/esp32s3/procpu  # First build (omit -b if default board is set)
west build -p always                                    # Pristine rebuild
west flash                                              # Flash to ESP32-S3
west espressif monitor                                  # Serial monitor (Ctrl+] to exit)
```

Or use the helper scripts to build, flash, and open the serial monitor in one step:

```bash
./run.sh    # Linux / macOS
run.bat     # Windows
```

## Status

Early prototyping — hardware purchased, firmware and mechanical design in progress.
