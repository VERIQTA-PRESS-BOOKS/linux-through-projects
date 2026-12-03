# Project 03 · Automated Linux Backup & Restore System

First edition, Chapter 5. Work from the project workspace in a disposable Ubuntu Server 24.04 LTS lab. Complete the chapter's source, vault and permissions checks before running backup or recovery steps. Use the administrator context specified for the step, particularly when configuring root's schedule.

| Book step | Download | Path in the lab workspace |
| --- | --- | --- |
| Phase 8, Build Backup Script Version 1 | [Starter backup script](scripts/phase-08/backup.sh) | `scripts/backup.sh` |
| Phase 9, Build the Production-Style Lab Script | [Improved backup script](scripts/backup.sh) | `scripts/backup.sh` |
| Build the Restore Script | [Restore script](scripts/restore.sh) | `scripts/restore.sh` |
| Automated Test Script | [Backup verifier](tests/test-backup.sh) | `tests/test-backup.sh` |

The two backup downloads intentionally share a lab destination. Use the starter in Phase 8, then replace it with the improved version at Phase 9. Follow the commands in the book to set permissions, choose the correct archive, and verify the restored file. Run the failure, recovery and cleanup steps only in your lab.

The exact script versions were tested with synthetic files on Ubuntu 24.04.5 LTS x86_64. The scheduled test used the chapter's accelerated every-minute exercise. The daily 02:00 occurrence remains unverified by that run.
