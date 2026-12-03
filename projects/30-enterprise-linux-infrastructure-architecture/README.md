# Project 30 · Enterprise Linux Infrastructure Architecture

First edition, Chapter 32. Use the [lab architecture](diagrams/lab-architecture.svg) to trace the client path through LB01, the two web hosts and the two application hosts to PostgreSQL. Follow the chapter to prepare the isolated management, backup, observability and recovery services.

| Book step | Download | Lab path |
| --- | --- | --- |
| 12.5, Create application | [Starter API](application/app.py) | `application/app.py` in the chapter workspace |
| Phase G, Connect Application to PostgreSQL | [Database helper](application/database.py) | `application/database.py` on ADMIN01 |

At Phase G, follow the chapter's API edits, database configuration and deployment steps together. Verify the health and orders responses from the client. Use sample data and keep the database password out of Git.

The starter API and database helper match the files used in separate hosted exercises. The starter was checked on two application hosts with a proxy and an independent client. The database helper was checked against PostgreSQL 16 in a separate staged exercise. These results cover those stages of the capstone.
