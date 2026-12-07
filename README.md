# Linux Through Projects

Official companion to *Linux Through Projects* by Ann Ogechi Felix, published by VERIQTA Press.

## Start here

1. **Set up your lab.** Read Chapters 1 and 2. If you need help setting up AWS, macOS, Linux, or WSL, open [Project 00 · Set up your Linux lab](projects/00-linux-lab-setup/README.md).
2. **Open your project.** Choose it in the table below and open the listed chapter in your book. If you're starting at the beginning, choose **Project 01, Chapter 3**.
3. **Use the files as you follow the chapter.** Each project page starts with what to prepare. It then shows the files or diagrams alongside the step that uses them and explains what to check before you finish. To copy a file, open it on GitHub and select **Raw**. Put it where the project page says and follow the chapter’s instructions to run it.
4. **Save your results and clean up.** Run the chapter’s checks, record what actually happened, and finish its recovery and cleanup steps. To show your work on GitHub, use the portfolio instructions below.

## Find your project

| Project | Chapter | Title |
| --- | --- | --- |
| 01 | 3 | [Linux User & Access Management System](projects/01-linux-user-and-access-management-system/README.md) |
| 02 | 4 | [Linux Server Security Hardening](projects/02-linux-server-security-hardening/README.md) |
| 03 | 5 | [Automated Linux Backup & Restore System](projects/03-automated-linux-backup-and-restore-system/README.md) |
| 04 | 6 | [Linux Storage Management Environment](projects/04-linux-storage-management-environment/README.md) |
| 05 | 7 | [Production-Style Linux Web Server](projects/05-production-style-linux-web-server/README.md) |
| 06 | 8 | [Linux Server Monitoring Tool](projects/06-linux-server-monitoring-tool/README.md) |
| 07 | 9 | [Linux Log Analysis & Security Tool](projects/07-linux-log-analysis-and-security-tool/README.md) |
| 08 | 10 | [Remote Linux Administration Toolkit](projects/08-remote-linux-administration-toolkit/README.md) |
| 09 | 11 | [Linux Service Reliability Project](projects/09-linux-service-reliability-project/README.md) |
| 10 | 12 | [Linux System Administration CLI](projects/10-linux-system-administration-cli/README.md) |
| 11 | 13 | [Production LEMP Web Application Platform](projects/11-production-lemp-web-application-platform/README.md) |
| 12 | 14 | [Centralized Linux Logging Platform](projects/12-centralized-linux-logging-platform/README.md) |
| 13 | 15 | [Automated Linux Configuration Management Platform](projects/13-automated-linux-configuration-management-platform/README.md) |
| 14 | 16 | [Highly Available Linux Web Platform](projects/14-highly-available-linux-web-platform/README.md) |
| 15 | 17 | [Linux Security Monitoring Platform](projects/15-linux-security-monitoring-platform/README.md) |
| 16 | 18 | [Linux Disaster Recovery Platform](projects/16-linux-disaster-recovery-platform/README.md) |
| 17 | 19 | [Linux Network Services Infrastructure](projects/17-linux-network-services-infrastructure/README.md) |
| 18 | 20 | [Containerized Linux Application Platform](projects/18-containerized-linux-application-platform/README.md) |
| 19 | 21 | [Linux CI/CD Deployment Server](projects/19-linux-ci-cd-deployment-server/README.md) |
| 20 | 22 | [Linux Incident Response Environment](projects/20-linux-incident-response-environment/README.md) |
| 21 | 23 | [Enterprise High-Availability Linux Infrastructure](projects/21-enterprise-high-availability-linux-infrastructure/README.md) |
| 22 | 24 | [Production Kubernetes Infrastructure on Linux](projects/22-production-kubernetes-infrastructure-on-linux/README.md) |
| 23 | 25 | [Enterprise Linux Identity & Access Platform](projects/23-enterprise-linux-identity-and-access-platform/README.md) |
| 24 | 26 | [Linux Observability Platform](projects/24-linux-observability-platform/README.md) |
| 25 | 27 | [Enterprise Linux Disaster Recovery Architecture](projects/25-enterprise-linux-disaster-recovery-architecture/README.md) |
| 26 | 28 | [Zero-Trust Linux Infrastructure](projects/26-zero-trust-linux-infrastructure/README.md) |
| 27 | 29 | [Enterprise Linux Automation Platform](projects/27-enterprise-linux-automation-platform/README.md) |
| 28 | 30 | [Linux Performance Engineering Platform](projects/28-linux-performance-engineering-platform/README.md) |
| 29 | 31 | [Production Linux Incident Simulation](projects/29-production-linux-incident-simulation/README.md) |
| 30 | 32 | [Enterprise Linux Infrastructure Architecture](projects/30-enterprise-linux-infrastructure-architecture/README.md) |

## Organize your own project repository

This guide applies to **all 30 projects**. Building a public portfolio is optional. Use this layout as a starting point and keep the files that fit the project you actually built.

~~~text
your-project/
├── README.md
├── .gitignore
├── docs/
│   ├── architecture.md
│   ├── verification.md
│   └── troubleshooting.md
├── scripts/          # Your scripts, if applicable
├── tests/            # Your checks, if applicable
└── screenshots/     # Sanitized images, if helpful
~~~

1. Create a repository in your own GitHub account. Start with **Private** while you prepare your files. Use a name that describes your project.
2. Write **README.md** first. Say what you built, which chapter you worked through, and what you verified. Link to your own notes. Credit the book and link to the official companion files you used.
3. Use **Add file → Create new file** in GitHub. To create a folder and file at once, type a path such as **docs/architecture.md** in the filename box. GitHub shows the folder after you commit a file in it. If you prefer your terminal, follow Chapter 2’s Git workflow.
4. In **docs/architecture.md**, list the hosts and services you actually set up. Draw the connections that matter to the project and label their direction and purpose. For a single-machine project, show how its accounts, files, or services fit together. Link the diagram from your README.
5. In **docs/verification.md**, record what you expected and what you observed. In **docs/troubleshooting.md**, describe a problem, what you changed, and what happened when you checked again. For Project 01, Chapter 3 also gives you named files for the access model, security decisions, and cleanup. Use the chapter’s filenames when it specifies them.
6. Keep credentials, private keys, private infrastructure details, and unredacted outputs outside anything you share. Add private output folders such as **evidence/** to **.gitignore** and check what is staged before committing. If a secret was already committed, removing the file from the current view does not remove it from history. Share only files you have permission to publish.

If the chapter calls for a structured report or handover, open the [engineering documentation templates](documentation-templates/README.md).
