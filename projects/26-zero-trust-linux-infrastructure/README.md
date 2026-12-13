# Project 26 · Zero-Trust Linux Infrastructure

## 1. Prepare your lab

Running your lab in AWS? Start with [Set up the seven-host lab on Amazon EC2](AWS-LAB-SETUP.md), then return to Chapter 28 for the walkthrough.

Use these checks with Chapter 28 after configuring the chapter’s private laboratory and its policies.

You’ll verify that the private lab allows the connections defined by the chapter’s policy and denies the ones outside it. The central verifier checks connectivity from `ADMIN01`, while the host checker reports local policy state.

## 2. Use the companion files

| Book step | Download | Destination |
| --- | --- | --- |
| 14.1 Security-control verification | [verify-zero-trust.sh](scripts/verification/verify-zero-trust.sh) | ADMIN01 project workspace, `scripts/verification/verify-zero-trust.sh` |
| 14.2 Host compliance | [zt-host-check](scripts/verification/zt-host-check) | Managed lab servers, `/usr/local/sbin/zt-host-check` |

### Prepare the files

At Section 14.1, open `nano scripts/verification/verify-zero-trust.sh` from the `ADMIN01` workspace. At Section 14.2, open `sudo nano /usr/local/sbin/zt-host-check` on the applicable managed host. You can use `vi` with the same paths and privileges. Paste and save each full script. Run `bash -n` with the saved path, then follow the chapter’s ownership, execute-permission and invocation steps.

In `nano`, press Ctrl+O, Enter and Ctrl+X to save and exit. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Compare the allowed and denied lab connections with the chapter’s expectations. Investigate any unexpected result before proceeding. At the scheduled-check step, inspect the host checker’s service result in the journal. For the AppArmor exercise, use a guest where AppArmor enforcement is enabled.
