# Project 14 · Highly Available Linux Web Platform

Use these files with Chapter 16. Use the isolated Ubuntu lab defined in Chapter 16. Complete the Nginx, HAProxy and Keepalived setup and confirm VIP ownership before running these checks.

| Book step | Download | Lab destination |
| --- | --- | --- |
| Phase 15: Create a Backend Test Script | [backend-test.sh](scripts/backend-test.sh) | `client01 · ~/high-availability-linux-platform/scripts/backend-test.sh` |
| Build a Final Health Script | [platform-health.sh](scripts/platform-health.sh) | `lb02 · ~/high-availability-linux-platform/scripts/platform-health.sh` |

Run the backend check through the virtual IP and verify that both backends respond. Confirm frontend reachability separately from the client.
