# Project 06 · Linux Server Monitoring Tool

## 1. Prepare your lab

Use these files with Chapter 8. Use the project's Ubuntu Server lab with systemd. Work as the learner account specified by the chapter and keep the workspace path used in the book.

You’ll build a monitor that captures machine health and a report that helps you interpret it. Start with the manual run in Chapter 8 so you know what a successful run looks like before you depend on the schedule.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| Phase 10, Build the Main Monitoring Script | [server-monitor.sh](scripts/server-monitor.sh) | `~/linux-server-monitoring/scripts/server-monitor.sh` |
| Build a Human-Readable Health Report | [health-report.sh](scripts/health-report.sh) | `~/linux-server-monitoring/scripts/health-report.sh` |

Work on the Ubuntu lab host. At Phase 10, open `nano ~/linux-server-monitoring/scripts/server-monitor.sh` or use `vi` with the same path. Paste the complete script and save. Run `bash -n ~/linux-server-monitoring/scripts/server-monitor.sh` to catch syntax errors. Use the chapter’s permission and run commands after its configuration is in place. Repeat the same edit and syntax-check process for `health-report.sh` when you reach the report section.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

Check the manual monitor result before enabling the schedule. Observe a scheduled run using the chapter’s five-minute check, then complete its failure exercises and cleanup. When you build the health report, look for memory, inode usage, failed systemd units and the end-of-report marker. Review journal excerpts before sharing them.
