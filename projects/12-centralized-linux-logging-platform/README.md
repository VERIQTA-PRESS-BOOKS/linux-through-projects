# Project 12 · Centralized Linux Logging Platform

First edition, Chapter 14. Use the four isolated Ubuntu Server guests named in the chapter. Set up name resolution for `log01` before enabling source forwarding. Keep TCP 514 within the private lab network.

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

Use the chapter’s checks before reloading rsyslog or enabling the timers. Confirm that each source sends a distinct heartbeat, that the collector sorts logs by host, and that local logging continues after cleanup.

Four-host validation covered automatic heartbeat delivery, hostname change and recovery, the disk-space exercise, and cleanup. Filtering, application file input, and rotation were checked separately in disposable Ubuntu fixtures. The project README and book identify when each file is used.
