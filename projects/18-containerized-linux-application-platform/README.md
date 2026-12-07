# Project 18 · Containerized Linux Application Platform

## 1. Prepare your lab

Use these files with Chapter 20. Build the chapter’s Compose workspace, application files, and environment configuration before running these helpers. Run them from the project context specified in the book.

You’ll deploy the Compose application, check that its services are healthy, and verify that a database backup can be restored. Build the application and environment files in Chapter 20 before using the helpers.

## 2. Use the companion files

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 17: Build the Deployment Script | [deploy.sh](scripts/deploy.sh) | Project workspace · scripts/deploy.sh |
| Phase 18: Build the Health Checker | [health-check.sh](scripts/health-check.sh) | Project workspace · scripts/health-check.sh |
| Build the Backup Script | [backup-db.sh](scripts/backup-db.sh) | Project workspace · scripts/backup-db.sh |

### Prepare and run each script

1. Open the file at the book step and on the host shown above. From the Compose project workspace, open `nano scripts/deploy.sh` at Phase 17. Use the same workspace for the health checker and database backup helper at their respective book steps. Keep the workspace path and account consistent with the chapter’s examples. You can use `vi` with the same path and privileges.
2. Paste the full script and save. In `nano`, use Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. Run `bash -n` followed by the saved script path, using the book’s access requirements. If it reports an error, compare your file with the download. Then apply the chapter’s execute permissions and use its run or service-start step.

## 3. Verify your result

Use the chapter’s health checks to confirm service and application readiness. Restore the backup into the separate test database specified in the chapter and check the seeded records before cleanup.
