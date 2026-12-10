# Project 01 · Linux User & Access Management System

Follow Chapter 3 of *Linux Through Projects*. Start on the isolated Ubuntu Server administration VM prepared in Section 3.5. Sign in as the named lab administrator. Keep the console and recovery point available.

**Keep Chapter 3 open and use the [command and file finder](COMMANDS.md) beside it.** It follows the chapter from setup to cleanup. Open the matching section whenever you need to copy a command or find a file.

## 1. What you’ll build and prepare

You’ll create departmental users and groups, control access to shared directories, delegate limited administrative tasks, and configure SSH. At the end, use Chapter 3’s access matrix to check both a permitted action and an action Linux should deny.

1. Follow Sections 3.3–3.5 to understand the accounts and prepare the server.
2. Follow Sections 3.6–3.12 to build the groups, users, permissions, administrative rules, and SSH access. The scripts below use the names and paths set up in those sections.
3. Use the three companion files at the steps indicated below. Run them in chapter order.
4. Complete the chapter’s failure exercises and repeat the access checks after restoring the baseline. Before Section 3.20 cleanup, save your portfolio notes outside the VM. Keep the audit output under the lab’s private evidence directory. See [how to organize your own project repository](../../README.md#organize-your-own-project-repository) for the files you can share.

Before you run the scripts, keep three ideas separate. Group membership describes the user’s role. File permissions decide what that role can read or change. The audit reports those settings, while the access test checks what individual users can actually do. Compare both results with the access matrix in Chapter 3.

### Section 3.6, Step 1 · Check for name conflicts

Run this check before creating any groups or users. The two `for` loops are in the book. You can paste both together into the Bash terminal on your lab VM. If you prefer to save and run them as a script, follow these steps.

1. From the named lab administrator’s terminal, run `cd ~/linux-user-access-management`.
2. Open `nano scripts/check-lab-names.sh` or `vi scripts/check-lab-names.sh`. Add `#!/usr/bin/env bash` on the first line. On the next line, paste the complete command block from Section 3.6, Step 1, starting with `for group` and ending at the second `done`.
3. In nano, press Ctrl+O, Enter and Ctrl+X. In vi, press `i` before entering text, then Esc, type `:wq` and press Enter to save and exit.
4. Run `bash -n scripts/check-lab-names.sh`. When the syntax check finishes without errors, run `bash scripts/check-lab-names.sh`. Bash can read the file without execute permission. To launch it directly instead, run `chmod u+x scripts/check-lab-names.sh` and then `./scripts/check-lab-names.sh`.
5. A sudo password prompt can appear because the check looks for existing home paths. Continue to Step 2 only if the check finishes without conflict messages or errors. If a conflict appears, follow Step 1’s recovery guidance before creating any accounts or groups.

## 2. Find your script

| Chapter step | Open this file on GitHub and use **Raw** to copy the script | What to look for |
| --- | --- | --- |
| 3.13 · Automating User Provisioning and Deprovisioning | [scripts/provision-lab-user.sh](scripts/provision-lab-user.sh) | Check the lab account’s identity and group. A retry should refuse to create a duplicate. |
| 3.14 · Implementing Access Auditing | [scripts/access-audit.sh](scripts/access-audit.sh) | Compare the accounts, groups, directory permissions, and delegated privileges with the chapter. |
| 3.15 · Testing Authorized and Unauthorized Operations | [tests/test-access.sh](tests/test-access.sh) | After the chapter creates the test files, expect ten PASS lines, including the expected denials. |

## 3. Copy and run a script in your lab terminal

1. Open the terminal connected to your Ubuntu lab VM. Run **hostname** and **whoami** to confirm the machine and account. Then enter the project directory created in Section 3.5:

   ~~~bash
   cd ~/linux-user-access-management
   pwd
   ls -d docs scripts tests screenshots evidence
   ~~~

2. At the chapter step, open its script link in the table. Select **Raw** and copy the file from the first line, **#!/usr/bin/env bash**, through the last line. If you are copying from a command panel in the book, leave the surrounding **cat** command and closing **BASH** marker out of the editor.
3. Open the destination shown in the table using either editor. This example is for Section 3.13. At the later steps, replace **scripts/provision-lab-user.sh** with the exact path in the table.

   - **nano:** Run **nano scripts/provision-lab-user.sh**. Paste the script into the editor. Press **Ctrl+O**, then **Enter** to save, and **Ctrl+X** to exit.
   - **vi:** Run **vi scripts/provision-lab-user.sh**. On a blank file, press **i** to enter insert mode. Paste the script, press **Esc**, type **:wq**, and press **Enter**. If the file already contains text, review it before replacing it. Paste one complete copy of the script.

4. Back at the shell, check the file before running it. An empty result from **bash -n** means Bash found no syntax errors. Fix any reported problem before continuing.

   ~~~bash
   head -n 1 scripts/provision-lab-user.sh
   bash -n scripts/provision-lab-user.sh
   ~~~

5. Follow the chapter’s run command. In this project the book uses **bash path/to/script**, which reads the file without needing an execute bit. If you want to launch a script directly with **./**, give your own account permission to execute it first. Use either invocation once for the initial run.

   ~~~bash
   # Book method
   bash scripts/provision-lab-user.sh
   ~~~

   ~~~bash
   # Alternative direct invocation
   chmod u+x scripts/provision-lab-user.sh
   ./scripts/provision-lab-user.sh
   ~~~

6. Run as the named lab administrator. The scripts prompt for **sudo** internally when required. Follow the chapter for expected results, what to investigate if a check fails, and when to move to the next step.

After Section 3.15, compare the results with the access matrix. An expected denial should produce a PASS because the boundary worked. If a test stops with FAIL, note the account, operation, and path it reports. Use the chapter to check the relevant group or permission, then rerun the test before starting the failure exercises.

If the editor reports **No such file or directory**, check **pwd** and repeat the workspace setup from Section 3.5. If direct execution reports **Permission denied**, check the saved file's permissions or use the book's **bash** invocation. Keep credentials, private keys, and unredacted lab reports out of your public repository.
