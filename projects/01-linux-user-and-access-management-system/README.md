# Project 01 · Linux User & Access Management System

Use this companion with Chapter 3 of *Linux Through Projects*. The book walks you through setting up departmental accounts, assigning access, and verifying the result. Open the [copyable listings](COMMANDS.md) when you reach the matching step.

## Follow Chapter 3 alongside this page

1. **Prepare your lab (§3.3–3.5).** Use the book to confirm the Ubuntu guest, sign in as your lab administrator, and create your project workspace.
2. **Build the access model (§3.6–3.12).** Follow the book to create users and groups, set up team directories, and configure sudo and SSH. Use the copyable listings below at the matching steps.
3. **Check how access works (§3.13–3.15).** Use the scripts below when the book reaches provisioning, auditing, and access testing. The audit reports how the system is configured. The access test checks what each user can actually do. An expected denial counts as a pass.
4. **Recover and finish (§3.16–3.20).** Follow the book’s failure exercises, final checks, and cleanup. Save your portfolio notes before cleaning up.

## Copy a script into your lab

1. Select the script link for your step. On the file page, click **Raw**, then copy from `#!/usr/bin/env bash` through the last line.
2. Switch to the Ubuntu lab terminal and run `cd ~/linux-user-access-management`. Use the exact path in the table below for the script you’re saving. The example below uses the provisioning script from Section 3.13.

### If you use nano

1. Run `nano scripts/provision-lab-user.sh`, substituting the path from the table if you’re on a later step.
2. Paste the script. If the file already contains a copy, keep just one complete copy.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to return to the shell.

### If you use vi

1. Run `vi scripts/provision-lab-user.sh`, substituting the path from the table if you’re on a later step.
2. Press **i** to enter insert mode, then paste the script. If the file already contains a copy, keep just one complete copy.
3. Press **Esc**, type **:wq**, and press **Enter** to save and return to the shell.

### Check and run the saved file

1. Run `bash -n scripts/provision-lab-user.sh` with your script’s path. If Bash reports an error, check the copied lines before continuing.
2. At the matching step in the book, run `bash scripts/provision-lab-user.sh` with your script’s path. This method needs no execute permission.
3. If you prefer to run it directly instead, use `chmod u+x scripts/provision-lab-user.sh`, then `./scripts/provision-lab-user.sh`. Use your actual script path for both commands.

If an editor says the directory doesn’t exist, run `pwd` and check the workspace setup in Section 3.5. If you copied from the book into an editor, remove the opening `cat` line and closing `BASH` marker. Those lines belong to the book’s direct-paste method.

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

1. Open the terminal for your Ubuntu lab VM. Check that you’re signed in as the lab administrator you verified in Section 3.5.
2. Open the [name-check block](COMMANDS.md#36-step-1--check-for-name-conflicts) and copy both loops together. Paste them at the Bash prompt and press Enter if the last line is still waiting.
3. Enter your lab administrator password if sudo prompts you. If the check prints a conflict or an error, follow Step 1 in the book before creating any users or groups.

If you want to save the check as a script, use the editor steps below with `scripts/check-lab-names.sh`. Put `#!/usr/bin/env bash` on the first line, then paste both loops below it. Use the syntax check and run steps with that filename.

### Section 3.10, Step 2 · Keep the same terminal open

Run both ACL blocks in the same Bash session. The first block sets `acl_dir` to the location of the temporary directory. The next block uses that value to check access and clean up. If you close that terminal, identify the temporary directory again before running the cleanup commands.

### Sections 3.11–3.12 · Know which terminal to use

- **Sudo policy, Section 3.11:** Use the guest console. When the book’s `visudo` command opens an editor, paste the single policy line from the table. Use the save-and-exit keys below for the editor you see. Fix any error `visudo` reports before testing Carol’s access.
- **Alice’s key file, Section 3.12:** Stay on the guest console and confirm the active user is Alice before opening her `authorized_keys` file. Paste the public key as one line, preserving existing entries. Use the vi keys below if you opened it with `vim`.
- **SSH login, Section 3.12:** Switch to your workstation terminal for the SSH command. In that same terminal, set `key="$HOME/.ssh/veriqta-alice"` in Bash or zsh, or `$key = "$env:USERPROFILE/.ssh/veriqta-alice"` in PowerShell. Adjust the path if your key is stored elsewhere. Replace `GUEST_IP` with the address from your lab. Use the book’s forwarding instructions if your lab uses a forwarded port.

See [how to organize your own project repository](../../README.md#organize-your-own-project-repository) when you’re ready to document your work.

## Interpret the access checks

- **§3.10:** Run the test and the line that prints `$?` consecutively. The number belongs to the immediately preceding command. A result of `1` is expected at the denial checkpoint. If sudo itself reports an error, resolve that first and repeat the test.
- **§3.15:** If the denied read says “No such file or directory,” check the file from the administrator session and repeat Alice’s allowed read before trying Erin’s read again. You need both results to distinguish an access restriction from a missing test file.
- **§3.16:** Before introducing the next failure, rerun the original read after restoring the setting. If the read still fails, return to the book’s diagnosis section and check the current group and directory mode before continuing.

### §3.12 · Verify the two keys at the right places

The fingerprint shown at the workstation’s first connection identifies the **server**. Compare it with the host fingerprint you recorded at the guest console. Alice’s public key is the separate `.pub` file you paste into her authorization file. If the server fingerprint differs, stop and verify the address or forwarded port. If the fingerprint matches but login fails, keep your administrator session open and check Alice’s key file, ownership, and modes from the console.
