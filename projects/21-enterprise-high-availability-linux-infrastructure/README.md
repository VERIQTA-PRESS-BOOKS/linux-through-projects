# Project 21 · Enterprise High-Availability Linux Infrastructure

First edition, Chapter 23. Prepare the isolated Ubuntu lab and identify where the VIP, frontend and backend checks are permitted. Keep the host roles and execution context specified in the chapter.

| Book step | Download | Lab destination |
| --- | --- | --- |
| 13.6 Create the HAProxy readiness script | [check-haproxy-local](scripts/check-haproxy-local) | `LB01 and LB02 · /usr/local/sbin/check-haproxy-local` |
| 14.3 Create cluster-health.sh | [cluster-health.sh](scripts/cluster-health.sh) | `~/enterprise-ha-linux/scripts/cluster-health.sh` |
| 16.4 Continuous request test | [failover-test.sh](scripts/failover-test.sh) | `~/enterprise-ha-linux/scripts/failover-test.sh` |

The readiness script passed against the live load balancer. The cluster health and failover tests ran with hosted lab addresses substituted. The health script distinguished healthy, degraded and unavailable service. Keep your own checkpoints for recovery and cleanup.
