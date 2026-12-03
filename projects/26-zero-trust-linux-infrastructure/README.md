# Project 26 · Zero-Trust Linux Infrastructure

Use these checks with Chapter 28 after configuring the chapter’s private laboratory and its policies.

| Book step | Download | Destination |
| --- | --- | --- |
| 14.1 Security-control verification | [verify-zero-trust.sh](scripts/verification/verify-zero-trust.sh) | ADMIN01 project workspace, `scripts/verification/verify-zero-trust.sh` |
| 14.2 Host compliance | [zt-host-check](scripts/verification/zt-host-check) | Managed lab servers, `/usr/local/sbin/zt-host-check` |

Use the chapter’s privileges and file permissions. Compare the expected allowed and denied connections, and investigate any host check that reports an inactive firewall. For the AppArmor exercise, use a guest with enforcement enabled.
