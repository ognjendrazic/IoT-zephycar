# Contributing

Thanks for your interest in contributing to **IoT-zephycar**!

## Workflow

1. Create a feature branch from `main` (e.g., `feat/motor-driver`, `docs/wiring-diagram`).
2. Make focused, well-tested changes.
3. Verify the firmware builds cleanly before opening a pull request:
   ```bash
   west build -p always
   ```
4. Open a Pull Request targeting `main` with a brief summary of your changes.

## Commit Messages

This project follows [Conventional Commits](https://www.conventionalcommits.org/):

```text
<type>: <short imperative summary>
```

Common types:
- `feat`: new feature or hardware support
- `fix`: bug fix
- `docs`: documentation updates
- `chore`: build, tooling, or maintenance changes
- `refactor`: code restructuring without behavior changes

## Code & Docs Guidelines

- Keep firmware C code consistent with Zephyr RTOS conventions (tabs for indentation, clear devicetree/Kconfig separation).
- Never commit `build/` artifacts or local editor scratch files.
- Update `docs/` when adding or changing hardware wiring, pinouts, or components.
