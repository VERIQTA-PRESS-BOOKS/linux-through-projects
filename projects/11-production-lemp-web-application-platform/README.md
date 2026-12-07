# Project 11 · Production LEMP Web Application Platform

## 1. Prepare your lab

Use these files with Chapter 13. Prepare the Ubuntu Server 24.04 LTS guest before configuring Nginx, PHP-FPM and MariaDB. Relative destinations are under `~/production-lemp-platform`. Follow the chapter’s file ownership and permission steps.

You’ll serve a PHP portal through Nginx and use MariaDB for its data. First confirm the portal works over HTTP. Then follow the chapter to add trusted HTTPS, check application health and back up the database.

## 2. Use the companion files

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

### Prepare the files for your current step

1. Find your current book step in the table. For example, in Phase 6, open `nano ~/production-lemp-platform/application/src/database.php` or use `vi` with the same path. Paste the full listing and save. Use the chapter’s administrative editing and permissions for files under `/etc`.
2. Generate the database credentials and lab certificates by following the book. Replace the example credential when creating `portal.env`. Keep the populated file and certificate private key out of Git.
3. Use the HTTP server block first. At Phase 16, use the HTTPS download at the same workspace destination. Follow the chapter’s installation steps and run its Nginx configuration check before reloading.
4. At Phases 20–22, save each Bash script at its listed destination, check it with `bash -n` followed by its path, and apply the chapter’s execute permission. Follow the book to choose the account and run command for each script.

In `nano`, save with Ctrl+O, press Enter, then exit with Ctrl+X. In `vi`, press `i` before pasting, then Esc followed by `:wq` and Enter to save and exit.

## 3. Verify your result

Use the chapter’s checks to confirm trusted HTTPS, the portal page and the database-backed health endpoint. Run the backup and recovery checks in order before the chapter’s cleanup.
