# Project 09 · Linux Service Reliability Project

## 1. Prepare your lab

Use these files with Chapter 11. Prepare the isolated Ubuntu Server lab and follow Chapter 11 to create the service accounts and directories before copying files. Keep the API bound to loopback and use the chapter’s Nginx routing. Run failure exercises only in the lab.

You’ll run an API, worker and heartbeat as managed services. Chapter 11 shows how their accounts, environment files and unit definitions fit together, then has you check how the services respond to failure and restart.

## 2. Use the companion files

| Book step | Download | Destination on the lab host |
| --- | --- | --- |
| Step 3: Create API Application | [app.py](api/app.py) | `/opt/veriqta-api/app.py` |
| PHASE 15: Build the Worker Service | [worker.sh](worker/worker.sh) | `/opt/veriqta-worker/worker.sh` |
| PHASE 20: Build Heartbeat Service | [heartbeat.sh](heartbeat/heartbeat.sh) | `/opt/veriqta-heartbeat/heartbeat.sh` |
| PHASE 9: Create veriqta-api.service | [veriqta-api.service](units/veriqta-api.service) | `/etc/systemd/system/veriqta-api.service` |
| PHASE 18: Create Worker Unit | [veriqta-worker.service](units/veriqta-worker.service) | `/etc/systemd/system/veriqta-worker.service` |
| PHASE 22: Create Heartbeat Unit | [veriqta-heartbeat.service](units/veriqta-heartbeat.service) | `/etc/systemd/system/veriqta-heartbeat.service` |
| PHASE 8: Create Environment Configuration | [veriqta-api.env.example](configs/veriqta-api.env.example) | `/etc/default/veriqta-api` |
| PHASE 17: Create Worker Environment File | [veriqta-worker.env.example](configs/veriqta-worker.env.example) | `/etc/default/veriqta-worker` |
| PHASE 21: Create Heartbeat Environment | [veriqta-heartbeat.env.example](configs/veriqta-heartbeat.env.example) | `/etc/default/veriqta-heartbeat` |
| PHASE 26: Build Service Health Script | [service-health.sh](scripts/service-health.sh) | `~/linux-service-reliability/scripts/service-health.sh` |
| PHASE 32: Create Automated Service Validation | [test-services.sh](tests/test-services.sh) | `~/linux-service-reliability/tests/test-services.sh` |

Follow the chapter in order and use the table to find the exact destination at each step. For files under your home directory, open the destination in `nano` or `vi`, paste the complete listing and save. Use the book’s administrative edit and ownership steps for `/opt` and `/etc`. Run `bash -n` on the Bash scripts before applying the chapter’s permissions. The environment and unit files are read by systemd, and the Python application starts through the service. Follow the chapter’s service verification and reload steps after installing the units.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

Check the API through the chapter’s request path, then inspect worker and heartbeat evidence separately before running the combined checks. Repeat the indicated checks after reboot. Use the failure and recovery steps in Chapter 11 before its cleanup.
