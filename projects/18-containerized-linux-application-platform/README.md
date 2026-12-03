# Project 18 · Containerized Linux Application Platform

First edition, Chapter 20. Build the chapter’s Compose workspace, application files, and environment configuration before running these helpers. Run them from the project context specified in the book.

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 17: Build the Deployment Script | [deploy.sh](scripts/deploy.sh) | Project workspace · scripts/deploy.sh |
| Phase 18: Build the Health Checker | [health-check.sh](scripts/health-check.sh) | Project workspace · scripts/health-check.sh |
| Build the Backup Script | [backup-db.sh](scripts/backup-db.sh) | Project workspace · scripts/backup-db.sh |

Use the book for setup, expected outcomes, recovery and cleanup. Copy only the file named at the current step.

The deployed services became healthy, the health checker reported nine passes, and the database backup restored all four seed records in a separate test database. The runtime checks were performed in stages.
