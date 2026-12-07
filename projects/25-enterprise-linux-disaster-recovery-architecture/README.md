# Project 25 · Enterprise Linux Disaster Recovery Architecture

## 1. Prepare your lab

Use these files with Chapter 27. Prepare the primary and recovery roles in the isolated Ubuntu lab. Use the chapter to create the application account, Python environment, database and protected environment file before starting the service.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| 12.12 Create application | [app.py](application/app.py) | `/srv/veriqta-app/app.py` |
| 12.14 Create systemd application service | [veriqta-app.service](units/veriqta-app.service) | `/etc/systemd/system/veriqta-app.service` |

## 3. Verify your result

Follow the chapter’s timed backup and recovery steps. Verify the recovered application and data before teardown.
