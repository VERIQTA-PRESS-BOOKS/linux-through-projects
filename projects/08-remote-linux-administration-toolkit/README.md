# Project 08 · Remote Linux Administration Toolkit

First edition, Chapter 10. Use the isolated Ubuntu Server 24.04 LTS lab. Complete the chapter's trusted SSH setup and create the project inventory before deploying a file.

At **Phase 36, Build Generic File Deployment Script**, copy [deploy-file.sh](scripts/deploy-file.sh) to `~/remote-linux-admin-toolkit/scripts/deploy-file.sh` on the administration workstation. Run it as the lab administrator using the chapter's arguments. Use only the project hosts and the designated destination. Verify the copied file at the destination before moving on.

The exact script ran on Ubuntu 24.04.5 LTS x86_64 with a control host and one managed worker. It reported an unreachable inventory entry, continued to the reachable worker, and returned a nonzero aggregate status. The successful transfer was checked byte for byte. Use the chapter for the full toolkit, independent SSH enrollment, and cleanup.
