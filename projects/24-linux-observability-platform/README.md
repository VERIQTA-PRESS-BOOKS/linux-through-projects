# Project 24 · Linux Observability Platform

## 1. Prepare your lab

Use these files with Chapter 26. Complete the chapter’s isolated five-host setup, collection configuration and service checks. Run these files from the project workspace on the host listed.

You’ll verify the monitoring stack from the administration machine and validate local configuration on the observability server. Use the host column to keep those checks separate.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| 14.1 Observability health script | [observability-health.sh](scripts/observability-health.sh) | `ADMIN01 · scripts/observability-health.sh` |
| 14.2 Validate configuration script | [validate-config.sh](scripts/validate-config.sh) | `OBS01 · scripts/validate-config.sh` |
| 14.3 Evidence collector | [collect-evidence.sh](scripts/collect-evidence.sh) | `ADMIN01 · scripts/collect-evidence.sh` |

### Prepare the files

Start on `ADMIN01` with `nano scripts/observability-health.sh` from the project workspace. Use `vi` with the same path if you prefer. At Section 14.2, switch to `OBS01` for configuration validation, then return to `ADMIN01` for the evidence collector. For each file, paste and save the full script, run `bash -n` with its saved path, and follow the chapter’s execute-permission and run steps.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Use the configuration check when the book calls for it. On `ADMIN01`, compare the health results before and after recovery, then verify that the expected evidence files are nonempty. Review them for sensitive details before sharing.
