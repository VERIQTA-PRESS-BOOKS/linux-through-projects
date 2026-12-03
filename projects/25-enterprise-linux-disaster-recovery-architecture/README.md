# Project 25 · Enterprise Linux Disaster Recovery Architecture

First edition, Chapter 27. Prepare the primary and recovery roles in the isolated Ubuntu lab. Use the chapter to create the application account, Python environment, database and protected environment file before starting the service.

| Book step | Download | Destination |
| --- | --- | --- |
| 12.12 Create application | [app.py](application/app.py) | `/srv/veriqta-app/app.py` |
| 12.14 Create systemd application service | [veriqta-app.service](units/veriqta-app.service) | `/etc/systemd/system/veriqta-app.service` |

The exact application and service unit were started on the recovered Ubuntu peer. The run used the recovered database on an alternate local port and an interpreter backed by Ubuntu packages. Follow the chapter for the timed backup, recovery checks and teardown.
