# Project 20 · Linux Incident Response Environment

## 1. Prepare your lab

Use these files with Chapter 22. Complete the chapter's setup on `app01` before running the collectors. Check that cron is installed and active, particularly on a minimal Ubuntu image.

## 2. Use the companion files

| Book step | Download | Destination on `app01` |
| --- | --- | --- |
| Phase 4 · Build the System Baseline | [collect-baseline.sh](scripts/collect-baseline.sh) | `/usr/local/sbin/veriqta-collect-baseline` |
| Build a Live-Response Collector | [collect-live-response.sh](scripts/collect-live-response.sh) | `/usr/local/sbin/veriqta-live-response` |

## 3. Verify your result

Follow the chapter's file ownership, permissions and invocation steps. The live-response collector takes the case ID from the walkthrough. Use the chapter's checks on the analyst host to confirm archive integrity before target cleanup.

Check each archive and its file manifest from the analyst host before cleaning up the target.

Keep collected logs and evidence private. Publish only sanitized findings and your own explanation in your portfolio.
