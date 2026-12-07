# Project 15 · Linux Security Monitoring Platform

## 1. Prepare your lab

Use these files with Chapter 17. Set up the collector and the monitored hosts as described in Chapter 17 before capturing baselines or checking log delivery.

You’ll use authentication records and listening sockets to establish what normal activity looks like on the lab hosts. Capture that baseline before the chapter introduces changes.

## 2. Use the companion files

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 7: Build Authentication Monitoring | [auth-monitor.sh](scripts/auth-monitor.sh) | security01 · /opt/veriqta-security-monitor/bin/auth-monitor.sh |
| Create a Listener Monitor | [veriqta-listener-monitor](scripts/veriqta-listener-monitor) | app01 · /usr/local/sbin/veriqta-listener-monitor |

### Prepare and run each script

1. Open the file at the book step and on the host shown above. On `security01`, use `sudo nano /opt/veriqta-security-monitor/bin/auth-monitor.sh` at Phase 7. When you reach the listener monitor, switch to `app01` and open its listed destination with the chapter’s administrative privileges. Use the chapter’s service setup to start the listener monitor. You can use `vi` with the same path and privileges.
2. Paste the full script and save. In `nano`, use Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. Run `bash -n` followed by the saved script path, using the book’s access requirements. If it reports an error, compare your file with the download. Then apply the chapter’s execute permissions and use its run or service-start step.

## 3. Verify your result

Compare the authentication report and listener observations against your baseline after each controlled lab exercise. Check which host produced the event and whether it reached the collector. Follow the chapter’s recovery and cleanup checks.
