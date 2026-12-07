# Project 29 · Production Linux Incident Simulation

## 1. Prepare your lab

Open Chapter 31 and prepare the lab described there before using the companion files.

## 2. Use the companion files

Use these files with Chapter 31. Prepare the isolated proxy, client and application roles. At **12.3 Build Orders API**, copy [app.py](application/app.py) to `/opt/orders-api/app.py` on the application host. Use the service identity, ownership, permissions and unit specified by the chapter. Capture the healthy client response before introducing a fault.

## 3. Verify your result

Verify the health and orders endpoints from the separate client before the incident exercise and after recovery.
