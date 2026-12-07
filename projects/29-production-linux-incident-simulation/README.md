# Project 29 · Production Linux Incident Simulation

## 1. Prepare your lab

Open Chapter 31 and prepare the lab described there before using the companion files.

You’ll observe an incident from the same client that uses the service, then verify that recovery restores the expected response.

## 2. Use the companion files

Use these files with Chapter 31. Prepare the isolated proxy, client and application roles. At **12.3 Build Orders API**, copy [app.py](application/app.py) to `/opt/orders-api/app.py` on the application host. Use the service identity, ownership, permissions and unit specified by the chapter. Capture the healthy client response before introducing a fault.

### Prepare the files

At Section 12.3, open `/opt/orders-api/app.py` on the application host using `nano` with the book’s administrative privileges. Paste the full listing and save. Follow Chapter 31 to set the file owner, permissions and service identity, and start the application using its systemd unit.

You can use `vi` with the same path and privileges. In `nano`, save with Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

From the separate client, check the health and orders endpoints before introducing the fault. Record the response at each incident checkpoint and compare it with the response after rollback. Complete the chapter’s cleanup after confirming recovery.
