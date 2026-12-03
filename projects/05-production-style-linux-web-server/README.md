# Project 05 · Production-Style Linux Web Server

First edition, Chapter 7. Prepare the Ubuntu 24.04 Nginx server and independent lab client. Configure the site, permissions, and firewall using the chapter before running these checks.

| Book step | Download | Lab destination |
| --- | --- | --- |
| PHASE 13: Build the Web Health Script | [web-health.sh](scripts/web-health.sh) | `~/production-web-server/scripts/web-health.sh` |
| Automated Final Validation | [web-validation.sh](tests/web-validation.sh) | `~/production-web-server/tests/web-validation.sh` |

Copy the listing at the step shown and use the chapter’s account, permissions and run command. Record the observed results before proceeding.

The exact health script passed nine checks and the final validator passed twelve in the live lab. Separate checks confirmed client HTTP access, firewall rollback, and Nginx startup after reboot. Follow the chapter to verify your client path and restore the original firewall and site state during cleanup.
