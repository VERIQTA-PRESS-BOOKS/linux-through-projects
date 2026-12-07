# Project 26 · Zero-Trust Linux Infrastructure

## 1. Prepare your lab

Use these checks with Chapter 28 after configuring the chapter’s private laboratory and its policies.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| 14.1 Security-control verification | [verify-zero-trust.sh](scripts/verification/verify-zero-trust.sh) | ADMIN01 project workspace, `scripts/verification/verify-zero-trust.sh` |
| 14.2 Host compliance | [zt-host-check](scripts/verification/zt-host-check) | Managed lab servers, `/usr/local/sbin/zt-host-check` |

## 3. Verify your result

Use the chapter’s privileges and file permissions. Compare the expected allowed and denied connections, and investigate any host check that reports an inactive firewall. For the AppArmor exercise, use a guest with enforcement enabled.
