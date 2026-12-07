# Project 30 · Enterprise Linux Infrastructure Architecture

## 1. Prepare your lab

Use these files with Chapter 32. Use the [lab architecture](diagrams/lab-architecture.svg) to trace the client path through LB01, the two web hosts and the two application hosts to PostgreSQL. Follow the chapter to prepare the isolated management, backup, observability and recovery services.

This capstone brings application delivery, databases, automation, monitoring and recovery together. Use the diagram to identify the machine responsible for each check before you start running commands.

## 2. Use the companion files

| Book step | Download | Lab path |
| --- | --- | --- |
| 12.5, Create application | [Starter API](application/app.py) | `application/app.py` in the chapter workspace |
| Phase G, Connect Application to PostgreSQL | [Database helper](application/database.py) | `application/database.py` on ADMIN01 |

Use the [automation bundle](downloads/Chapter-32-Staged-Ansible.zip) at the Ansible phase. Extract it on ADMIN01 and follow the chapter’s copy-plan and validation steps. Import the [Grafana dashboard](downloads/Chapter-32-Capstone-Dashboard.json) after configuring the Prometheus and Loki data sources described in Chapter 32.

### Prepare the files

At Step 12.5, open `nano application/app.py` from the project workspace and save the full starter listing. At Phase G, save the database helper as `application/database.py` on `ADMIN01`, then follow the book’s API edits, database configuration and deployment steps. Keep populated credentials out of Git. At the automation phase, use the bundle’s copy plan to put files in the chapter’s workspace. For Grafana, configure the book’s data sources before importing the dashboard.

You can use `vi` with the same path and privileges. In `nano`, save with Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

From the client, verify the health and orders responses through the web tier. In Grafana, confirm panels show data for the services you configured. Verify the database backup and restore separately, then follow Chapter 32’s integrated recovery and cleanup checks.
