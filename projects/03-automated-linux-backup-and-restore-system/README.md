# Project 03 · Automated Linux Backup & Restore System

## 1. Prepare your lab

Use these files with Chapter 5. Work from the project workspace in a disposable Ubuntu Server 24.04 LTS lab. Complete the chapter's source, vault and permissions checks before running backup or recovery steps. Use the administrator context specified for the step, particularly when configuring root's schedule.

## 2. Use the companion files

| Book step | Download | Path in the lab workspace |
| --- | --- | --- |
| Phase 8, Build Backup Script Version 1 | [Starter backup script](scripts/phase-08/backup.sh) | `scripts/backup.sh` |
| Phase 9, Build the Production-Style Lab Script | [Improved backup script](scripts/backup.sh) | `scripts/backup.sh` |
| Build the Restore Script | [Restore script](scripts/restore.sh) | `scripts/restore.sh` |
| Automated Test Script | [Backup verifier](tests/test-backup.sh) | `tests/test-backup.sh` |

## 3. Verify your result

The two backup downloads intentionally share a lab destination. Use the starter in Phase 8, then replace it with the improved version at Phase 9. Follow the commands in the book to set permissions, choose the correct archive, and verify the restored file. Run the failure, recovery and cleanup steps only in your lab.

Use the accelerated schedule in Chapter 5 to observe a backup during your session. Restore a test file and compare it with the original before switching to the daily schedule.
