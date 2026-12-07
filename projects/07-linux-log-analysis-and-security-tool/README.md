# Project 07 · Linux Log Analysis & Security Tool

## 1. Prepare your lab

Use these files with Chapter 9. Prepare the Ubuntu Server lab and inspect journal visibility from the account specified in Chapter 9. Use synthetic events and authorized logs. Review generated reports before sharing them.

## 2. Use the companion files

| Book step | Download | Destination on the lab host |
| --- | --- | --- |
| PHASE 18: Build the Main Analyzer | [log-security-analyzer.sh](scripts/log-security-analyzer.sh) | `~/linux-log-security-tool/scripts/log-security-analyzer.sh` |
| PHASE 24: Build Automated Tests | [analyzer-tests.sh](tests/analyzer-tests.sh) | `~/linux-log-security-tool/tests/analyzer-tests.sh` |
| PHASE 26: Build a Human-Readable System Log Report | [system-log-report.sh](scripts/system-log-report.sh) | `~/linux-log-security-tool/scripts/system-log-report.sh` |

## 3. Verify your result

Use the chapter’s setup and verification instructions before running a file. Copy, configure and execute only the listings for your current step.

Compare the analyzer result at baseline, after the chapter’s controlled service failure, and after recovery. Run the test suite and investigate any failed cases.
