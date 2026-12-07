# Project 28 · Linux Performance Engineering Platform

## 1. Prepare your lab

Use these files with Chapter 30. Prepare the isolated Ubuntu Server lab and identify PERF01, LOAD01 and NET01. Run these two scripts from the project workspace on PERF01. Install the packages in the chapter first.

## 2. Use the companion files

| Book step | Download | Destination in the lab workspace |
| --- | --- | --- |
| 12.1 Capture hardware baseline | [capture-system-baseline.sh](scripts/capture-system-baseline.sh) | `scripts/capture-system-baseline.sh` |
| 12.2 Capture live performance snapshot | [capture-performance.sh](scripts/capture-performance.sh) | `scripts/capture-performance.sh` |

## 3. Verify your result

Give the idle and loaded runs distinct labels and use comparable sampling intervals. Check the evidence directory for the resulting measurements and record any unavailable metrics. Keep workload generation on the roles specified in the chapter. Review collected host details before sharing the results.

Use a guest that exposes pressure stall information for the PSI exercise. Compare idle and loaded measurements and record any unavailable metrics.
