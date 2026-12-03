# Project 15 · Linux Security Monitoring Platform

First edition, Chapter 17. Set up the collector and the monitored hosts as described in Chapter 17 before capturing baselines or checking log delivery.

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 7: Build Authentication Monitoring | [auth-monitor.sh](scripts/auth-monitor.sh) | security01 · /opt/veriqta-security-monitor/bin/auth-monitor.sh |
| Create a Listener Monitor | [veriqta-listener-monitor](scripts/veriqta-listener-monitor) | app01 · /usr/local/sbin/veriqta-listener-monitor |

Use the book for setup, expected outcomes, recovery and cleanup. Copy only the file named at the current step.

The authentication monitor was exercised with a real lab SSH rejection. The listener monitor detected an added loopback listener and returned to its baseline after the listener stopped. These checks cover the two downloads. Follow the chapter for the remaining monitoring and recovery exercises.
