# Project 28 · Linux Performance Engineering Platform

## 1. Prepare your lab

Use these files with Chapter 30. Prepare the isolated Ubuntu Server lab and identify PERF01, LOAD01 and NET01. Run these two scripts from the project workspace on PERF01. Install the packages in the chapter first.

You’ll compare an idle system with the same system under load. Collect measurements on `PERF01` and generate workloads on the machines assigned in Chapter 30.

## 2. Use the companion files

| Book step | Download | Destination in the lab workspace |
| --- | --- | --- |
| 12.1 Capture hardware baseline | [capture-system-baseline.sh](scripts/capture-system-baseline.sh) | `scripts/capture-system-baseline.sh` |
| 12.2 Capture live performance snapshot | [capture-performance.sh](scripts/capture-performance.sh) | `scripts/capture-performance.sh` |

### Prepare the files

At Section 12.1, open `nano scripts/capture-system-baseline.sh` on `PERF01` from the project workspace. Repeat at Section 12.2 for `scripts/capture-performance.sh`. Paste and save each complete script. Run `bash -n` with the saved path, then follow the chapter’s execute-permission and run commands.

You can use `vi` with the same path and privileges. In `nano`, save with Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Give idle and loaded runs distinct labels and use comparable sampling intervals. Check the evidence directory before comparing results. Use a guest that exposes pressure stall information for the PSI exercise and record metrics your lab cannot supply. Review host details before sharing your results.
