# Project 20 · Linux Incident Response Environment

Use these files with Chapter 22 of the first edition. Complete the chapter's setup on `app01` before running the collectors. Check that cron is installed and active, particularly on a minimal Ubuntu image.

| Book step | Download | Destination on `app01` |
| --- | --- | --- |
| Phase 4 · Build the System Baseline | [collect-baseline.sh](scripts/collect-baseline.sh) | `/usr/local/sbin/veriqta-collect-baseline` |
| Build a Live-Response Collector | [collect-live-response.sh](scripts/collect-live-response.sh) | `/usr/local/sbin/veriqta-live-response` |

Follow the chapter's file ownership, permissions and invocation steps. The live-response collector takes the case ID from the walkthrough. Use the chapter's checks on the analyst host to confirm archive integrity before target cleanup.

Both collectors ran against deployed services on Ubuntu 24.04.5 LTS. The incident and post-recovery archives also passed checksum and per-file manifest checks on an independent analyst host. The complete printed incident sequence still awaits a continuous live replay.

Keep collected logs and evidence private. Publish only sanitized findings and your own explanation in your portfolio.
