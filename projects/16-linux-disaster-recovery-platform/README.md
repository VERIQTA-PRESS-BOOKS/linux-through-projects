# Project 16 · Linux Disaster Recovery Platform

## 1. Prepare your lab

Use these files with Chapter 18. Prepare the isolated Ubuntu Server lab and assign the production, backup and recovery roles before copying these listings. Use the account and permissions specified by the chapter for each destination.

You’ll create a backup on `prod01`, store it on `backup01`, and verify that `recovery01` can use it independently. Each host has a different role, so confirm where you are before creating, validating or removing files.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| Phase 16, Build the Backup Script | [create-backup.sh](scripts/create-backup.sh) | `/opt/veriqta-dr/bin/create-backup.sh` on `prod01` |
| Phase 19, Implement Retention | [veriqta-backup-retention](scripts/veriqta-backup-retention) | `/usr/local/sbin/veriqta-backup-retention` on `backup01` |
| Build a Backup Validator | [validate-backup.sh](scripts/validate-backup.sh) | `/opt/veriqta-dr/bin/validate-backup.sh` on the host handling the backup set, including `recovery01` during independent recovery |

### Prepare and run each script

1. Open the file at the book step and on the host shown above. At Phase 16, open `sudo nano /opt/veriqta-dr/bin/create-backup.sh` on `prod01`. Prepare the retention and validation helpers at their own checkpoints. Confirm the backup repository path on `backup01` before executing retention, which can remove older backup sets. You can use `vi` with the same path and privileges.
2. Paste the full script and save. In `nano`, use Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. Run `bash -n` followed by the saved script path, using the book’s access requirements. If it reports an error, compare your file with the download. Then apply the chapter’s execute permissions and use its run or service-start step.

## 3. Verify your result

Observe a scheduled backup arriving on `backup01`. On `recovery01`, follow the book to validate the copied backup set before restoring it. Verify the restored application and data there before cleanup.
