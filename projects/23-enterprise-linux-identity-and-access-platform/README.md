# Project 23 · Enterprise Linux Identity & Access Platform

## 1. Prepare your lab

Open Chapter 25 and prepare the lab described there before using the companion files.

You’ll prepare the identity hosts for discovery and enrollment. Use Chapter 25’s RHEL 9 setup, or its optional AWS EC2 setup if that is where your lab runs. Complete the applicable network, DNS and time configuration before running the preflight.

## 2. Use the companion files

Use [scripts/preflight-check.sh](scripts/preflight-check.sh) with Section 14.1 of Chapter 25. Save it as `scripts/preflight-check.sh` in your project workspace and follow the book’s preparation and invocation steps.

### Prepare the files

At Section 14.1, open `nano scripts/preflight-check.sh` from the project workspace, or use `vi` with the same path. Paste the full listing and save. Run `bash -n scripts/preflight-check.sh`, then use the book’s execute-permission and invocation steps.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Confirm both IdM hosts resolve and the LDAP and Kerberos discovery records match the lab. Check time synchronization separately. Resolve any failed check before enrolling clients.
