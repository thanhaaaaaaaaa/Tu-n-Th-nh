# Enzo OS Setup

This folder contains the setup files for running Enzo OS on macOS.

## Files

- `CHECK_SYSTEM.command`: double-click to check installed software.
- `INSTALL_SOFTWARE.command`: double-click to install the required software.
- `RUN_ENZO_OS.command`: double-click to open the Enzo OS folder.
- `PUSH_TO_GITHUB.command`: double-click to push Enzo OS to the configured GitHub repo.
- `check_system.sh`: terminal version of the checker.
- `install_mac.sh`: terminal version of the installer.

## Recommended order

1. Run `CHECK_SYSTEM.command`.
2. Run `INSTALL_SOFTWARE.command` if anything important is missing.
3. Run `CHECK_SYSTEM.command` again.
4. Run `RUN_ENZO_OS.command`.

## Notes

- Docker Desktop and VS Code are installed through Homebrew Cask.
- Codex CLI is installed with npm from the OpenAI package `@openai/codex`.
- If macOS asks for your password, that is normal for system-level installation.
- Do not install random Codex-related packages with similar names.
