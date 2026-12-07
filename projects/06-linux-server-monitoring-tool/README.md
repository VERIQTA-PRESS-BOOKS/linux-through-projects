# Project 06 · Linux Server Monitoring Tool

## 1. Prepare your lab

Use these files with Chapter 8. Use the project's Ubuntu Server lab with systemd. Work as the learner account specified by the chapter and keep the workspace path used in the book.

## 2. Use the companion files

When you reach **Build a Human-Readable Health Report**, copy [health-report.sh](scripts/health-report.sh) to `~/linux-server-monitoring/scripts/health-report.sh`. Follow the chapter's permissions and execution steps. Check that the report includes memory, inode usage, failed systemd units and the end-of-report marker. Save the output to the reports directory if you are collecting evidence. Review journal excerpts before sharing them.

## 3. Verify your result

At **Phase 10, Build the Main Monitoring Script**, copy [server-monitor.sh](scripts/server-monitor.sh) to `~/linux-server-monitoring/scripts/server-monitor.sh`. Run it only after completing the chapter's workspace and configuration steps. Use the chapter's monitoring checks before setting up the schedule.

Observe a scheduled run, then verify the five-minute schedule in the chapter before completing the failure exercises and cleanup.
