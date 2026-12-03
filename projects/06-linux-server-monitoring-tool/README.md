# Project 06 · Linux Server Monitoring Tool

First edition, Chapter 8. Use the project's Ubuntu Server lab with systemd. Work as the learner account specified by the chapter and keep the workspace path used in the book.

When you reach **Build a Human-Readable Health Report**, copy [health-report.sh](scripts/health-report.sh) to `~/linux-server-monitoring/scripts/health-report.sh`. Follow the chapter's permissions and execution steps. Check that the report includes memory, inode usage, failed systemd units and the end-of-report marker. Save the output to the reports directory if you are collecting evidence. Review journal excerpts before sharing them.

At **Phase 10, Build the Main Monitoring Script**, copy [server-monitor.sh](scripts/server-monitor.sh) to `~/linux-server-monitoring/scripts/server-monitor.sh`. Run it only after completing the chapter's workspace and configuration steps. Use the chapter's monitoring checks before setting up the schedule.

Both exact scripts were tested on Ubuntu 24.04.5 LTS x86_64. The scheduled monitor test used a one-minute interval. Use the chapter's instructions for the five-minute schedule, complete failure exercises and cleanup.
