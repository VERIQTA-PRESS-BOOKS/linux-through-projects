# Project 07 · Linux Log Analysis & Security Tool

First edition, Chapter 9. Prepare the Ubuntu Server lab and inspect journal visibility from the account specified in Chapter 9. Use synthetic events and authorized logs. Review generated reports before sharing them.

| Book step | Download | Destination on the lab host |
| --- | --- | --- |
| PHASE 18: Build the Main Analyzer | [log-security-analyzer.sh](scripts/log-security-analyzer.sh) | `~/linux-log-security-tool/scripts/log-security-analyzer.sh` |
| PHASE 24: Build Automated Tests | [analyzer-tests.sh](tests/analyzer-tests.sh) | `~/linux-log-security-tool/tests/analyzer-tests.sh` |
| PHASE 26: Build a Human-Readable System Log Report | [system-log-report.sh](scripts/system-log-report.sh) | `~/linux-log-security-tool/scripts/system-log-report.sh` |

Use the chapter’s setup and verification instructions before running a file. Copy, configure and execute only the listings for your current step.

All three exact files were checked in a disposable Ubuntu 24.04.5 LTS guest. The analyzer returned INFO at baseline, WARNING for a controlled failed unit, and INFO after reset. The test suite reported 15 passes. A separate fixture covered other analyzer states. Exercise only the failure conditions listed for your lab.
