# Project 21 · Enterprise High-Availability Linux Infrastructure

## 1. Prepare your lab

Use these files with Chapter 23. Prepare the isolated Ubuntu lab and identify where the VIP, frontend and backend checks are permitted. Keep the host roles and execution context specified in the chapter.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| 13.6 Create the HAProxy readiness script | [check-haproxy-local](scripts/check-haproxy-local) | `LB01 and LB02 · /usr/local/sbin/check-haproxy-local` |
| 14.3 Create cluster-health.sh | [cluster-health.sh](scripts/cluster-health.sh) | `~/enterprise-ha-linux/scripts/cluster-health.sh` |
| 16.4 Continuous request test | [failover-test.sh](scripts/failover-test.sh) | `~/enterprise-ha-linux/scripts/failover-test.sh` |

### Prepare the checks in chapter order

1. At Step 13.6, save the readiness script as `/usr/local/sbin/check-haproxy-local` on both load balancers. Open it with `sudo nano` or `sudo vi`, then follow the chapter’s ownership, execute-permission and service checks.
2. At Step 14.3, save `cluster-health.sh` under `scripts/` in the project workspace. Use the chapter’s separate frontend and backend checks. If your administration host cannot reach the backend network directly, follow the book’s instructions to run that portion from `lb01`.
3. At Step 16.4, open `nano ~/enterprise-ha-linux/scripts/failover-test.sh` or use `vi` with the same path. Save the full script, apply the chapter’s execute permission, and follow the book’s run command with your lab’s virtual IP.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter. Check Bash scripts with `bash -n` followed by the file path before running them.

## 3. Verify your result

Record the virtual IP owner and a successful client response before starting the failover exercise. During the exercise, track client responses separately from the load balancer’s local health. After recovery, confirm who owns the virtual IP and repeat the client request before cleanup.
