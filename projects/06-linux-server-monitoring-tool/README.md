# Project 06 · Linux Server Monitoring Tool

## 1. Prepare your lab

Use these files with Chapter 8. Use the project's Ubuntu Server lab with systemd. Work as the learner account specified by the chapter and keep the workspace path used in the book.

You’ll build a monitor that captures machine health and a report that helps you interpret it. Start with the manual run in Chapter 8 so you know what a successful run looks like before you depend on the schedule.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| Phase 10, Build the Main Monitoring Script | [server-monitor.sh](scripts/server-monitor.sh) | `~/linux-server-monitoring/scripts/server-monitor.sh` |
| Phase 14, Build a Test Script | [monitor-tests.sh](tests/monitor-tests.sh) | `~/linux-server-monitoring/tests/monitor-tests.sh` |
| Build a Human-Readable Health Report | [health-report.sh](scripts/health-report.sh) | `~/linux-server-monitoring/scripts/health-report.sh` |

Work on the Ubuntu lab host. At Phase 10, open `nano ~/linux-server-monitoring/scripts/server-monitor.sh` or use `vi` with the same path. Paste the complete script and save. Run `bash -n ~/linux-server-monitoring/scripts/server-monitor.sh` to catch syntax errors. Use the chapter’s permission and run commands after its configuration is in place. Save each later script at the path in the table. For a refresher on saving and running a Bash file, see [Copy a script into your lab](../01-linux-user-and-access-management-system/README.md#copy-a-script-into-your-lab) and use your Project 06 paths.


## 3. Verify your result

Check the manual monitor result before enabling the schedule. Observe a scheduled run using the chapter’s five-minute check, then complete its failure exercises and cleanup. When you build the health report, look for memory, inode usage, failed systemd units and the end-of-report marker. Review journal excerpts before sharing them.

## Check these handoffs as you work

- **Phases 9–11 · Configuration to manual run.** Keep `config/monitor.conf` in the same project workspace as the scripts. Run as the ordinary user who owns the workspace. Read the latest `SUMMARY` before treating a nonzero exit as a setup error. The monitor returns `1` for a warning or unknown condition and `2` for a critical condition.
- **Phases 12–13 · Manual run to cron.** Install the entry in that same user’s crontab. Keep the line below intact when you paste it into `crontab -e`. After saving, wait for the next five-minute boundary and look for a new `MONITOR_START` and `SUMMARY` in `logs/monitor.log`. If nothing new appears, check cron’s service status and `logs/cron.log` before starting another manual run. If a `flock -n` invocation exits without a new start entry, check whether another run held the lock. Running the script directly bypasses the wrapper.
- **Phase 14 · Tests and alerts.** Run the downloaded test script as your ordinary lab account at its chapter step. The tests check dependencies and metric parsing. To prove a warning or critical alert, use the book’s controlled failure exercises and check the new log entry for the metric you changed. Restore your original thresholds before the next exercise.
- **Cleanup · Stop scheduling first.** In your own crontab, remove only the project entry and verify that unrelated jobs remain. Wait for any active monitor to finish before removing the lock file.

### Phase 13 · Copy the cron entry as one line

~~~cron
*/5 * * * * flock -n "$HOME/linux-server-monitoring/logs/monitor.lock" "$HOME/linux-server-monitoring/scripts/server-monitor.sh" >>"$HOME/linux-server-monitoring/logs/cron.log" 2>&1
~~~
