# Project 08 · Remote Linux Administration Toolkit

Use these files with Chapter 10. Use the isolated Ubuntu Server 24.04 LTS lab. Complete the chapter's trusted SSH setup and create the project inventory before deploying a file.

At **Phase 36, Build Generic File Deployment Script**, copy [deploy-file.sh](scripts/deploy-file.sh) to `~/remote-linux-admin-toolkit/scripts/deploy-file.sh` on the administration workstation. Run it as the lab administrator using the chapter's arguments. Use only the project hosts and the designated destination. Verify the copied file at the destination before moving on.

Check that an unreachable inventory host is reported and that the transfer still reaches its intended destination. Verify the transferred file on the managed host.
