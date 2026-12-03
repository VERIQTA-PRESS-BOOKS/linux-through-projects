# Project 11 · Production LEMP Web Application Platform

First edition, Chapter 13. Prepare the Ubuntu Server 24.04 LTS guest before configuring Nginx, PHP-FPM and MariaDB. Relative destinations are under `~/production-lemp-platform`. Follow the chapter’s file ownership and permission steps.

| Book step | Download | Lab destination |
| --- | --- | --- |
| Phase 5: Store Application Configuration Safely | [portal.env.example](config/portal.env.example) | `/etc/veriqta-portal/portal.env` |
| Phase 6: Build the PHP Database Layer | [database.php](application/src/database.php) | `application/src/database.php` |
| Phase 7: Build the Web Application | [index.php](application/public/index.php) | `application/public/index.php` |
| Phase 8: Build a Health Endpoint | [health.php](application/public/health.php) | `application/public/health.php` |
| Create the Server Block | [portal.veriqta.test.conf](config/nginx/http/portal.veriqta.test.conf) | `config/nginx/portal.veriqta.test.conf` |
| Step 5: Define the Certificate Identity | [portal-openssl.cnf](config/tls/portal-openssl.cnf) | `config/tls/portal-openssl.cnf` |
| Step 7: Create Certificate Extensions | [portal-ext.cnf](config/tls/portal-ext.cnf) | `config/tls/portal-ext.cnf` |
| Phase 16: Enable HTTPS | [portal.veriqta.test.conf](config/nginx/https/portal.veriqta.test.conf) | `config/nginx/portal.veriqta.test.conf` |
| Phase 20: Automate Deployment | [deploy.sh](automation/deploy.sh) | `automation/deploy.sh` |
| Phase 21: Build an Operational Health Checker | [health-check.sh](scripts/health-check.sh) | `scripts/health-check.sh` |
| Phase 22: Back Up MariaDB | [backup-db.sh](scripts/backup-db.sh) | `scripts/backup-db.sh` |

Start with the HTTP configuration. Replace it with the HTTPS version when the chapter directs you to enable HTTPS. Generate the lab certificates and database credentials using the book. The environment example contains a value to replace. Keep the populated file and private keys out of Git.

The listed files match the Ubuntu lab archive. The live checks covered deployment, HTTP and trusted HTTPS, application and database health, firewall behavior, and cleanup. Follow the chapter’s SQL and certificate commands at their original steps.
