# Project 26 · Zero-Trust Linux Infrastructure

Use these checks with Chapter 28 of the first edition after configuring the chapter’s private laboratory and its policies.

| Book step | Download | Destination |
| --- | --- | --- |
| 14.1 Security-control verification | [verify-zero-trust.sh](scripts/verification/verify-zero-trust.sh) | ADMIN01 project workspace, `scripts/verification/verify-zero-trust.sh` |
| 14.2 Host compliance | [zt-host-check](scripts/verification/zt-host-check) | Managed lab servers, `/usr/local/sbin/zt-host-check` |

Follow the chapter’s privilege and file-permission instructions. Controlled fixtures exercised the verifier’s allowed and denied outcomes and the host check’s inactive-firewall failure. Live AppArmor enforcement and the complete seven-host walkthrough remain unverified.
