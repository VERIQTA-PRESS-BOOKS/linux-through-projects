# Project 03 · Automated Linux Backup & Restore System

Keep Chapter 5 of *Linux Through Projects* open. Use this page to copy the four scripts and find their matching steps. Work in the disposable Ubuntu Server lab you prepared in the chapter.

## Copy a script into your lab

1. Choose the script for your current step from the table below. Open the file, select **Raw**, and copy from `#!/usr/bin/env bash` through the last line.
2. In your Ubuntu lab terminal, run `cd ~/linux-backup-restore-system`. The editor examples use `scripts/backup.sh`. Use the path in the table for the restore script or verifier.

### If you use nano

1. Run `nano scripts/backup.sh`.
2. Paste one complete copy. When you reach Phase 9, replace the starter’s contents with the improved script.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to return to the shell.

### If you use vi

1. Run `vi scripts/backup.sh`. To clear the starter at Phase 9, press **Esc**, type `:%d`, and press **Enter**.
2. Press **i**, then paste one complete copy.
3. Press **Esc**, type **:wq**, and press **Enter** to save and return to the shell.

### Check and run the saved file

1. Run `bash -n scripts/backup.sh` with the path you used. If Bash reports an error, check the pasted file before continuing.
2. Run `chmod u+x scripts/backup.sh` with the same path so the book’s `./` command can run it.
3. Use the run command at the matching step in Chapter 5. Follow the book’s checks before moving to the next phase.

## Find the file for your current step

| Book step | Download | Save as |
| --- | --- | --- |
| Phase 8 · Build Backup Script Version 1 | [Starter backup script](scripts/phase-08/backup.sh) | `scripts/backup.sh` |
| Phase 9 · Build the Production-Style Lab Script | [Improved backup script](scripts/backup.sh) | `scripts/backup.sh`, replacing the starter |
| Build the Restore Script | [Restore script](scripts/restore.sh) | `scripts/restore.sh` |
| Automated Test Script | [Backup verifier](tests/test-backup.sh) | `tests/test-backup.sh` |

## Check these handoffs as you work

- **Starter to improved backup:** The Phase 8 archive begins with `starter-company-app_`. For the later checksum, restore, and verifier steps, use an improved `company-app_` archive and its matching checksum.
- **Manual run to scheduled run:** Use the book’s root-controlled copy under `/opt/project03-backup` for cron. Enter each job on **one line** in the crontab, even if it wraps across several lines in the PDF. In Phase 15, look for a new archive timestamp after the test schedule was saved, and check the cron log from that run. Then remove the every-minute entry and confirm the intended daily entry remains.
- **Archive to restore:** Replace `BACKUP_NAME` with the name of the improved archive you verified. If the name you copied already ends in `.tar.gz`, use that extension once. Check that the recovery directory is empty or absent. Inspect the restored content there before copying anything back to the live lab path.
- **Verification to cleanup:** Run the verifier at the book’s automated test step and investigate any failed check. Save the evidence you want to keep outside the lab, then use the book’s cleanup inventory. Remove only the Project 03 cron entries and verify that unrelated jobs remain.

## Use evidence from the right backup run

- **Checksum and recovery:** Match the archive’s full filename to its checksum file before testing the restore. If the checksum fails or references a different archive, stop and select an intact pair. An archive can exist even when it cannot be verified or restored.
- **Phase 15:** Compare the archive timestamps before and after the cron test. If there is no new archive, check the root crontab and cron log using the chapter’s checks before trying a manual backup. A manual run cannot establish that the schedule fired.

## Phases 14–15 · Copy the cron line without the PDF’s line wraps

In the guest, finish the book’s root-controlled staging step before opening root’s crontab. Each entry below is one line. Use the daily entry at Phase 14 and add the every-minute entry only for the Phase 15 test.

**Daily backup**

~~~cron
0 2 * * * PROJECT_DIR=/opt/project03-backup /opt/project03-backup/scripts/backup.sh >> /opt/project03-backup/logs/cron.log 2>&1
~~~

**Temporary test**

~~~cron
* * * * * PROJECT_DIR=/opt/project03-backup /opt/project03-backup/scripts/backup.sh >> /opt/project03-backup/logs/cron.log 2>&1
~~~

If you later edit a working copy under your home directory, cron still uses the staged copy. For a failed scheduled run, inspect the cron output in `/opt/project03-backup/logs/cron.log` and the staged script’s log in `/opt/project03-backup/logs/backup.log`. Remove the temporary entry after the test and preserve unrelated jobs.
