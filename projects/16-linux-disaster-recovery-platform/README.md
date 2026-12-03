# Project 16 · Linux Disaster Recovery Platform

First edition, Chapter 18. Prepare the isolated Ubuntu Server lab and assign the production, backup and recovery roles before copying these listings. Use the account and permissions specified by the chapter for each destination.

| Book step | Download | Lab destination |
| --- | --- | --- |
| Phase 16, Build the Backup Script | [create-backup.sh](scripts/create-backup.sh) | `/opt/veriqta-dr/bin/create-backup.sh` on `prod01` |
| Phase 19, Implement Retention | [veriqta-backup-retention](scripts/veriqta-backup-retention) | `/usr/local/sbin/veriqta-backup-retention` on `backup01` |
| Build a Backup Validator | [validate-backup.sh](scripts/validate-backup.sh) | `/opt/veriqta-dr/bin/validate-backup.sh` on the host handling the backup set, including `recovery01` during independent recovery |

Before running retention, verify that the repository path points to the disposable lab. Follow the chapter to validate the backup set before restoring data. Verify the restored application from the recovery host and record your results before cleanup.

The three exact files were exercised in the Ubuntu 24.04.5 LTS three-host lab with documented staging adaptations. The timer was accelerated during execution. The ordinary hourly tick and a complete replay of every failure exercise remain outside that run's evidence.
