# Project 01 · Linux User & Access Management System

Use this companion with Chapter 3 of *Linux Through Projects*. The book walks you through setting up departmental accounts, assigning access, and verifying the result. Open the [copyable listings](COMMANDS.md) when you reach the matching step.

## Follow Chapter 3 alongside this page

1. **Prepare your lab (§3.3–3.5).** Use the book to confirm the Ubuntu guest, sign in as your lab administrator, and create your project workspace.
2. **Build the access model (§3.6–3.12).** Follow the book to create users and groups, set up team directories, and configure sudo and SSH. Use the copyable listings below at the matching steps.
3. **Check how access works (§3.13–3.15).** Use the scripts below when the book reaches provisioning, auditing, and access testing. The audit reports how the system is configured. The access test checks what each user can actually do. An expected denial counts as a pass.
4. **Recover and finish (§3.16–3.20).** Follow the book’s failure exercises, final checks, and cleanup. Save your portfolio notes before cleaning up.

## Find the file for your current step

| Book step | What to open | Where to use it |
| --- | --- | --- |
| §3.6, Step 1 | [Name-check block](COMMANDS.md#36-step-1--check-for-name-conflicts) | Paste into Bash on the lab VM or save it using the steps below. |
| §3.11 | [Sudo policy line](COMMANDS.md#311--sudo-policy-line) | Paste into the policy file opened by the book’s `visudo` step. |
| §3.12 | [SSH command](COMMANDS.md#312--workstation-ssh-command) | Run from your workstation with your lab key path and guest address. |
| §3.13 | [Provisioning script](scripts/provision-lab-user.sh) | Save as `scripts/provision-lab-user.sh` in your lab workspace. |
| §3.14 | [Audit script](scripts/access-audit.sh) | Save as `scripts/access-audit.sh` in your lab workspace. |
| §3.15 | [Access test script](tests/test-access.sh) | Save as `tests/test-access.sh` in your lab workspace. Create the test files in the book before running it. |

### Section 3.6, Step 1 · Check for name conflicts

Run this check before creating any groups or users. The two `for` loops are in the book. You can paste both together into the Bash terminal on your lab VM. If you prefer to save and run them as a script, follow these steps.

1. From the named lab administrator’s terminal, run `cd ~/linux-user-access-management`.
2. Open `nano scripts/check-lab-names.sh` or `vi scripts/check-lab-names.sh`. Add `#!/usr/bin/env bash` on the first line. On the next line, paste the complete command block from Section 3.6, Step 1, starting with `for group` and ending at the second `done`.
3. In nano, press Ctrl+O, Enter and Ctrl+X. In vi, press `i` before entering text, then Esc, type `:wq` and press Enter to save and exit.
4. Run `bash -n scripts/check-lab-names.sh`. When the syntax check finishes without errors, run `bash scripts/check-lab-names.sh`. Bash can read the file without execute permission. To launch it directly instead, run `chmod u+x scripts/check-lab-names.sh` and then `./scripts/check-lab-names.sh`.
5. A sudo password prompt can appear because the check looks for existing home paths. Continue to Step 2 only if the check finishes without conflict messages or errors. If a conflict appears, follow Step 1’s recovery guidance before creating any accounts or groups.

## Copy a script into your lab

1. Select the script link for your step. On the file page, click **Raw**, then copy the whole script, starting with `#!/usr/bin/env bash`.
2. Switch to your Ubuntu lab terminal and go to `~/linux-user-access-management`. Open the filename shown in Chapter 3 with `nano` or `vi`, then paste the script. Use the save-and-exit keys above.
3. Run `bash -n` followed by the filename you saved. If Bash reports an error, check that you copied the whole script. Then use the run command in Chapter 3.

See [how to organize your own project repository](../../README.md#organize-your-own-project-repository) when you’re ready to document your work.
