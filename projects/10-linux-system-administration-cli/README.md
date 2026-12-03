# Project 10 · Linux System Administration CLI

First edition, Chapter 12. Build the CLI phase by phase in an isolated Ubuntu Server 24.04 LTS guest. These downloads are the completed assembly of the chapter files. Use them to compare your work after completing the applicable phases.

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

Keep the directory layout intact under `~/linux-system-administration-cli` when testing the assembled files. Follow the chapter to install the user configuration and select the intended account. Use the chapter’s cleanup steps after testing any system-wide symlink or temporary test unit.

The exact assembly ran on Ubuntu 24.04.5 LTS x86_64. The CLI suite reported 17 passes. Health classification, invalid configuration, missing files, and the temporary system-wide symlink were also exercised. The chapter explains how to reproduce the individual checks and record your results.
