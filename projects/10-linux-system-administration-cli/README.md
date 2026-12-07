# Project 10 · Linux System Administration CLI

## 1. Prepare your lab

Use these files with Chapter 12. Build the CLI phase by phase in an isolated Ubuntu Server 24.04 LTS guest. These downloads are the completed assembly of the chapter files. Use them to compare your work after completing the applicable phases.

You’ll build one command-line entry point for several Linux administration tasks. Chapter 12 builds and verifies one part at a time so you can locate a problem in the entry point, configuration or underlying functions.

## 2. Use the companion files

| Book steps | Download | Lab path under the project workspace |
| --- | --- | --- |
| Phases 3, 15 and 41, with the Failure Lab 5 validation additions | [Shared library](lib/common.sh) | `lib/common.sh` |
| Phases 4–12 | [System functions](lib/system.sh) | `lib/system.sh` |
| Phases 16–25 | [Health functions](lib/health.sh) | `lib/health.sh` |
| Phase 27 | [Diagnostics](lib/diagnostics.sh) | `lib/diagnostics.sh` |
| Phases 28 and 41 | [CLI entry point](bin/sysadminctl) | `bin/sysadminctl` |
| Phase 13 | [Configuration example](config/sysadminctl.conf.example) | `config/sysadminctl.conf.example` |
| Phase 37 | [CLI test suite](tests/test-cli.sh) | `tests/test-cli.sh` |
| Phase 39 | [Health tests](tests/test-health.sh) | `tests/test-health.sh` |

Keep `bin`, `lib`, `config` and `tests` in the chapter’s workspace. To edit the entry point, open `nano ~/linux-system-administration-cli/bin/sysadminctl` or use `vi` with the same path. Save your work, run `bash -n` against the entry point, and use the chapter’s execute-permission command. The entry point loads the libraries from `lib`; use the entry point and the chapter’s test scripts to exercise that code.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

From the project directory, run `./bin/sysadminctl --help` and confirm that the chapter’s subcommands are listed. At the test phases, compare the output for valid commands, missing files and invalid configuration with the checks in Chapter 12. Use the chapter’s cleanup after testing the system-wide symlink or temporary test unit.
