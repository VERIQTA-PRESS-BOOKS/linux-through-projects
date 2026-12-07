# Project 30 · Enterprise Linux Infrastructure Architecture

## 1. Prepare your lab

Use these files with Chapter 32. Use the [lab architecture](diagrams/lab-architecture.svg) to trace the client path through LB01, the two web hosts and the two application hosts to PostgreSQL. Follow the chapter to prepare the isolated management, backup, observability and recovery services.

## 2. Use the companion files

| Book step | Download | Lab path |
| --- | --- | --- |
| 12.5, Create application | [Starter API](application/app.py) | `application/app.py` in the chapter workspace |
| Phase G, Connect Application to PostgreSQL | [Database helper](application/database.py) | `application/database.py` on ADMIN01 |

Use the [automation bundle](downloads/Chapter-32-Staged-Ansible.zip) at the Ansible phase. Extract it on ADMIN01 and follow the chapter’s copy-plan and validation steps. Import the [Grafana dashboard](downloads/Chapter-32-Capstone-Dashboard.json) after configuring the Prometheus and Loki data sources described in Chapter 32.

## 3. Verify your result

At Phase G, follow the chapter's API edits, database configuration and deployment steps together. Verify the health and orders responses from the client. Use sample data and keep the database password out of Git.

Verify the API through the web tier from the client. Verify the database backup and restore separately before checking the integrated recovery path.
