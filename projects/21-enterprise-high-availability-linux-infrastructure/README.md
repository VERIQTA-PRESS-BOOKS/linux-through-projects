# Project 21 · Enterprise High-Availability Linux Infrastructure

## 1. Prepare your lab

Use these files with Chapter 23. Prepare the isolated Ubuntu lab and identify where the VIP, frontend and backend checks are permitted. Keep the host roles and execution context specified in the chapter.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| 13.6 Create the HAProxy readiness script | [check-haproxy-local](scripts/check-haproxy-local) | `LB01 and LB02 · /usr/local/sbin/check-haproxy-local` |
| 14.3 Create cluster-health.sh | [cluster-health.sh](scripts/cluster-health.sh) | `~/enterprise-ha-linux/scripts/cluster-health.sh` |
| 16.4 Continuous request test | [failover-test.sh](scripts/failover-test.sh) | `~/enterprise-ha-linux/scripts/failover-test.sh` |

## 3. Verify your result

Compare the health results before, during, and after failover. Verify the client-visible service after recovery.
