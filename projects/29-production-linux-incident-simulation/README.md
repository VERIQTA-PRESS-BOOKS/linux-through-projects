# Project 29 · Production Linux Incident Simulation

First edition, Chapter 31. Prepare the isolated proxy, client and application roles. At **12.3 Build Orders API**, copy [app.py](application/app.py) to `/opt/orders-api/app.py` on the application host. Use the service identity, ownership, permissions and unit specified by the chapter. Capture the healthy client response before introducing a fault.

The exact Orders API ran in the hosted staged recovery checks. The independent client verified the health and orders endpoints before the incident and after recovery. Use the book for the incident sequence, rollback and cleanup.
