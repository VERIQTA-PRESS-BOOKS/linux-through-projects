# Project 03 · Automated Linux Backup & Restore System

## 1. Prepare your lab

Use these files with Chapter 5. Work from the project workspace in a disposable Ubuntu Server 24.04 LTS lab. Complete the chapter's source, vault and permissions checks before running backup or recovery steps. Use the administrator context specified for the step, particularly when configuring root's schedule.

An archive on disk shows that a backup was written. A checksum checks whether that archive has changed. A restore into a separate directory shows whether you can recover the expected files.

## 2. Use the companion files

| Book step | Download | Path in the lab workspace |
| --- | --- | --- |
| Phase 8, Build Backup Script Version 1 | [Starter backup script](scripts/phase-08/backup.sh) | `scripts/backup.sh` |
| Phase 9, Build the Production-Style Lab Script | [Improved backup script](scripts/backup.sh) | `scripts/backup.sh` |
| Build the Restore Script | [Restore script](scripts/restore.sh) | `scripts/restore.sh` |
| Automated Test Script | [Backup verifier](tests/test-backup.sh) | `tests/test-backup.sh` |

### Copy and prepare the file

1. On the guest named in the chapter, open a terminal and run **hostname** and **whoami**. Enter the workspace you created in the chapter:

   ~~~bash
   cd ~/linux-backup-restore-system
   pwd
   ~~~

2. Open the download from the table and select **Raw**. Copy the script starting with **#!/usr/bin/env bash**. Open the destination in your terminal with **nano scripts/backup.sh** or **vi scripts/backup.sh**. Use the matching destination from the table for the other files.
3. In **nano**, paste, press **Ctrl+O**, **Enter**, then **Ctrl+X**. In **vi**, press **i**, paste, then press **Esc**, type **:wq**, and press **Enter**. If replacing an earlier version, replace its contents with one complete copy.
4. Back at the shell, check syntax and make the file executable. Repeat with the correct path for each script.

   ~~~bash
   bash -n scripts/backup.sh
   chmod u+x scripts/backup.sh
   ~~~

   If Bash prints a syntax error, fix the saved file before continuing. Use the commands below to run the script at the right point in the chapter.

### Run the backup, restore, and verification at their chapter steps

1. In Phase 8, syntax-check and make **scripts/backup.sh** executable, then run **sudo ./scripts/backup.sh**. Check for a timestamped **starter-company-app_** archive. This first version does not create the checksum used by the final verifier.
2. In Phase 9, replace that file with the improved download. Repeat the syntax and permissions checks. In Phase 11, run **sudo PROJECT_DIR="$HOME/linux-backup-restore-system" ./scripts/backup.sh** as printed. Check the new **company-app_** archive, its checksum, and **logs/backup.log**.
3. Save and check **scripts/restore.sh** when the book introduces it. Follow the chapter to choose the actual improved archive and verify the separate recovery destination is empty before running the restore command. Compare the recovered file with the source before making any change to live data.
4. At the automated test step, check **tests/test-backup.sh**, make it executable, and run **sudo ./tests/test-backup.sh**. Investigate any failed check before cleanup.

## 3. Verify your result

The two backup downloads intentionally share a lab destination. Use the starter in Phase 8, then replace it with the improved version at Phase 9. Follow the commands in the book to set permissions, choose the correct archive, and verify the restored file. Run the failure, recovery and cleanup steps only in your lab.

Use the accelerated schedule in Chapter 5 to observe a backup during your session. Restore a test file and compare it with the original before switching to the daily schedule.
