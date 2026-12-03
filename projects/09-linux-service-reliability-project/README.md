# Project 09 · Linux Service Reliability Project

First edition, Chapter 11. Prepare the isolated Ubuntu Server lab and follow Chapter 11 to create the service accounts and directories before copying files. Keep the API bound to loopback and use the chapter’s Nginx routing. Run failure exercises only in the lab.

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

Use the chapter’s setup and verification instructions before running a file. Copy, configure and execute only the listings for your current step.

The exact listings were used in the integrated Ubuntu lab. The verification scripts ran against the deployed services, and a persistent hosted run checked startup after reboot. For the environment files, use the permissions and values specified in the chapter and retain loopback binding. Follow the book for worker dependencies, failure checks and cleanup.
