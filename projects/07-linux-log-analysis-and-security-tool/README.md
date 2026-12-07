# Project 07 · Linux Log Analysis & Security Tool

## 1. Prepare your lab

Use these files with Chapter 9. Prepare the Ubuntu Server lab and inspect journal visibility from the account specified in Chapter 9. Use synthetic events and authorized logs. Review generated reports before sharing them.

You’ll turn system logs into a report that helps you distinguish ordinary activity from events worth investigating. Start with the log sources and sample events in Chapter 9 so you have known input to compare with the analyzer’s results.

## 2. Use the companion files

| Book step | Download | Destination on the lab host |
| --- | --- | --- |
| PHASE 18: Build the Main Analyzer | [log-security-analyzer.sh](scripts/log-security-analyzer.sh) | `~/linux-log-security-tool/scripts/log-security-analyzer.sh` |
| PHASE 24: Build Automated Tests | [analyzer-tests.sh](tests/analyzer-tests.sh) | `~/linux-log-security-tool/tests/analyzer-tests.sh` |
| PHASE 26: Build a Human-Readable System Log Report | [system-log-report.sh](scripts/system-log-report.sh) | `~/linux-log-security-tool/scripts/system-log-report.sh` |

On the lab host, open the destination for your current phase. For the main analyzer, use `nano ~/linux-log-security-tool/scripts/log-security-analyzer.sh` or `vi` with the same path. Paste and save the complete script, then run `bash -n ~/linux-log-security-tool/scripts/log-security-analyzer.sh`. Follow Chapter 9 for the file’s execute permission, log source and run command. Repeat this process with the appropriate path for each later script.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

Compare the analyzer at baseline, after the chapter’s controlled service failure, and after recovery. Check that each report covers the intended log source and time range. Run the automated tests at Phase 24 and investigate failures before building the report at Phase 26.
