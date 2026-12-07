# Project 20 · Linux Incident Response Environment

## 1. Prepare your lab

Use these files with Chapter 22. Complete the chapter's setup on `app01` before running the collectors. Check that cron is installed and active, particularly on a minimal Ubuntu image.

## 2. Use the companion files

| Book step | Download | Destination on `app01` |
| --- | --- | --- |
| Phase 4 · Build the System Baseline | [collect-baseline.sh](scripts/collect-baseline.sh) | `/usr/local/sbin/veriqta-collect-baseline` |
| Build a Live-Response Collector | [collect-live-response.sh](scripts/collect-live-response.sh) | `/usr/local/sbin/veriqta-live-response` |

### Prepare the collectors on app01

1. At Phase 4, open `sudo nano /usr/local/sbin/veriqta-collect-baseline` on `app01`. Paste the complete baseline script and save. You can use `sudo vi` with the same path.
2. Use the chapter’s ownership and execute-permission commands and capture the baseline before beginning the incident exercises. When you reach the live-response step, repeat the edit and permission steps for `/usr/local/sbin/veriqta-live-response`. Pass the case ID from the walkthrough when the book tells you to run it.
3. Use the book’s evidence-transfer steps to move the resulting case archive to the analyst host.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter. Check Bash scripts with `bash -n` followed by the file path before running them.

## 3. Verify your result

From the analyst host, verify that the archive opens and its manifest matches the collected files. Finish the chapter’s evidence checks before cleaning up `app01`. Keep raw logs and evidence private. For your portfolio, share sanitized findings and explain what changed from your baseline.
