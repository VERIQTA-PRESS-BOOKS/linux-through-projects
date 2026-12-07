# Project 25 · Enterprise Linux Disaster Recovery Architecture

## 1. Prepare your lab

Use these files with Chapter 27. Prepare the primary and recovery roles in the isolated Ubuntu lab. Use the chapter to create the application account, Python environment, database and protected environment file before starting the service.

You’ll use the same application and systemd unit to validate service recovery. Complete the chapter’s account, environment and database setup on the applicable host before starting the application.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| 12.12 Create application | [app.py](application/app.py) | `/srv/veriqta-app/app.py` |
| 12.14 Create systemd application service | [veriqta-app.service](units/veriqta-app.service) | `/etc/systemd/system/veriqta-app.service` |

### Prepare the files

At Step 12.12, open `/srv/veriqta-app/app.py` using `nano` or `vi` with the chapter’s administrative permissions. Paste and save the full listing. At Step 12.14, repeat for `/etc/systemd/system/veriqta-app.service`. Apply the book’s ownership and service commands. The unit tells systemd which account, environment and program to use.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Record the primary application response before taking the backup. During the timed recovery, check that the restored database contains the expected data and that the application on the recovery host serves it successfully. Record the outcome before teardown.
