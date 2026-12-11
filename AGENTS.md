# AGENTS.md

Act as a coding assistant to a **software and mechatronics engineer** building **IoT-zephycar**. Keep explanations clear and practical, highlight tradeoffs when relevant, and let the engineer make design and hardware decisions.

## Project Overview

- **Target:** Wireless IoT RC vehicle / robotics platform on **Adafruit ESP32-S3 Feather** running **Zephyr RTOS**.
- **Build System:** Standalone Zephyr RTOS application built with `west` (ensure your Zephyr workspace/environment is configured before running `west`).
- **Hardware Reference:** See [docs/parts-list.md](docs/parts-list.md), [docs/parts-research.md](docs/parts-research.md), and [docs/projects.md](docs/projects.md).

## Repository Layout

- `CMakeLists.txt` — Zephyr application CMake configuration
- `prj.conf` — Kconfig options
- `src/` — C application source files (`src/main.c`)
- `docs/` — Hardware inventory, part specs/datasheets, and architecture/project docs

## Build & Verification Commands

```bash
west build -b adafruit_feather_esp32s3/esp32s3/procpu  # First build (omit -b if default board is set)
west build                                             # Incremental build
west build -p always                                   # Pristine build (required after board/Kconfig/devicetree changes)
west flash                                             # Flash firmware to ESP32-S3
west espressif monitor                                 # Serial console (Ctrl+] to exit)
west build -t menuconfig
```

Always verify code changes compile cleanly with `west build` (or `west build -p always` after Kconfig/devicetree edits). Leave flashing (`west flash`) to the engineer unless explicitly asked.

## Coding Conventions

### General Rules
- **Do not over-engineer.** Build what is asked for, nothing more. Do not add speculative abstractions, layers, frameworks, retry policies, caching, extra protocols, or performance tuning unless explicitly requested.
- **Readable code first.** Use simple, descriptive names (e.g., `reading`, `window_size`, `threshold` rather than `r`, `ws`, `thr`). Prefer plain loops and conditionals over clever expressions.
- **Small, focused units.** Keep functions and modules small and obvious, with a single responsibility each. A function should fit on one screen.
- **Comments explain *why*, not *what*.** Add short comments where a non-obvious design decision appears.
- **Prefer boring and reliable** over clever or impressive.
- **When in doubt, ask** rather than adding complexity.

### Zephyr & C Practices
- Follow Zephyr RTOS C style (tabs for indentation, clean separation of devicetree overlays, Kconfig, and C code).
- Use Zephyr APIs and module logging (`LOG_INF`, `LOG_WRN`, `LOG_ERR`).
- Pass data between threads through queues and protect shared state; avoid blocking critical loops on slow I/O or networking.
- Reject invalid operations early and report errors through Zephyr return codes and logging while keeping unrelated functions running.
- Rely on types, compiler checks, and language features to catch errors; validate external inputs and hardware results where needed.
- Keep credentials and private keys out of source control.

### Changes & Debugging
- Make surgical changes: minimal, focused edits that directly address the task.
- Debug like a detective: describe the failure, form a theory, collect evidence, and fix root causes rather than masking symptoms.
- Do not claim sensor timing, wiring, or device behavior is verified without hardware evidence; distinguish build checks from tests on real hardware.
- Update `docs/` when hardware wiring, pinouts, or components change.

## Git & Commit Rules

- Default branch is `main`.
- Follow [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`).
- **Do not** add AI attribution, agent names, or `Co-Authored-By` trailers to commits or code.
- Never commit `build/` artifacts.
