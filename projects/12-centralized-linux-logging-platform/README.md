# Project 12 · Centralized Linux Logging Platform

## 1. Prepare your lab

Use these files with Chapter 14. Use the four isolated Ubuntu Server guests named in the chapter. Set up name resolution for `log01` before enabling source forwarding. Keep TCP 514 within the private lab network.

You’ll collect logs from `web01`, `app01` and `db01` on `log01`. The Host column tells you where to make each change. The collector listens and stores incoming logs, while the source machines forward events and send heartbeats.

## 2. Use the companion files

| Book step | Download | Host | Destination |
| --- | --- | --- | --- |
| Phase 7: Enable TCP Log Reception | [10-remote-input.conf](config/collector/10-remote-input.conf) | log01 | `/etc/rsyslog.d/10-remote-input.conf` |
| Phase 9: Organize Remote Logs by Host | [20-remote-storage.conf](config/collector/20-remote-storage.conf) | log01 | `/etc/rsyslog.d/20-remote-storage.conf` |
| Create the Forwarding Configuration | [90-central-forwarding.conf](config/clients/90-central-forwarding.conf) | web01, app01, db01 | `/etc/rsyslog.d/90-central-forwarding.conf` |
| Phase 14: Configure Security Filtering | [15-security-filter.conf](config/collector/15-security-filter.conf) | log01 | `/etc/rsyslog.d/15-security-filter.conf` |
| Phase 15: Configure Error Filtering | [16-error-filter.conf](config/collector/16-error-filter.conf) | log01 | `/etc/rsyslog.d/16-error-filter.conf` |
| Configure rsyslog File Input | [91-application-files.conf](config/clients/91-application-files.conf) | app01 | `/etc/rsyslog.d/91-application-files.conf` |
| Phase 20: Build a Source Freshness Checker | [source-freshness.sh](scripts/source-freshness.sh) | log01 | `~/centralized-linux-logging-platform/scripts/source-freshness.sh` |
| Phase 21: Create Logging Heartbeats | [veriqta-log-heartbeat](scripts/veriqta-log-heartbeat) | web01, app01, db01 | `/usr/local/sbin/veriqta-log-heartbeat` |
| Create a systemd Timer | [veriqta-log-heartbeat.service](systemd/veriqta-log-heartbeat.service) | web01, app01, db01 | `/etc/systemd/system/veriqta-log-heartbeat.service` |
| Create a systemd Timer | [veriqta-log-heartbeat.timer](systemd/veriqta-log-heartbeat.timer) | web01, app01, db01 | `/etc/systemd/system/veriqta-log-heartbeat.timer` |
| Phase 22: Create a Full Platform Health Check | [logging-health.sh](scripts/logging-health.sh) | log01 | `~/centralized-linux-logging-platform/scripts/logging-health.sh` |
| Phase 24: Configure logrotate | [veriqta-central-logs](config/collector/veriqta-central-logs) | log01 | `/etc/logrotate.d/veriqta-central-logs` |

### Prepare the files for your current step

1. Before editing, check your terminal is connected to the host shown in the table. Complete the collector input and storage steps before turning on forwarding from the sources.
2. Open the listed destination using `nano` or `vi`. Use the chapter’s administrative edit for system files. For the Phase 20 script, for example, open `nano ~/centralized-linux-logging-platform/scripts/source-freshness.sh` on `log01`, paste the full listing and save.
3. Check Bash scripts with `bash -n` followed by the destination path, then follow the chapter’s permission and execution steps. For rsyslog changes, use the chapter’s `sudo rsyslogd -N1` check on the edited host before restarting the service. Install the heartbeat script, unit and timer on each source before enabling its timer as directed in the book.

In `nano`, save with Ctrl+O, press Enter, then exit with Ctrl+X. In `vi`, press `i` before pasting, then Esc followed by `:wq` and Enter to save and exit.

## 3. Verify your result

Send the chapter’s test events and confirm that `log01` files each event under its source host. Check that scheduled heartbeats arrive from all three sources, then repeat the checks after the hostname and disk-space recovery exercises. Verify filtering and rotation at their book checkpoints and confirm local logging still works after cleanup.
