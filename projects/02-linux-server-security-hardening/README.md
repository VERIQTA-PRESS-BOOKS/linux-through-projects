# Project 02 · Linux Server Security Hardening

Keep Chapter 4 of *Linux Through Projects* open as you work. Use this page to copy the longer files and check which terminal to use at the matching steps.

## Follow Chapter 4 alongside this page

1. **Prepare the guest (§4.5).** Open the VM console, take the recovery point in the book, and record the starting state before making changes. The book creates your workspace at `~/linux-server-security-hardening`.
2. **Apply and verify the controls (§4.6–4.15).** Follow the book’s order. Use the SSH snippets and audit script when you reach their sections.
3. **Finish the exercises and cleanup (§4.16–4.20).** Read each expected result before running the exercise. Use the automated test when you reach it in Section 4.19, then choose the cleanup route in the book.

## Copy a script into your lab

1. Select the script link for your current step in the table below. On the file page, click **Raw** and copy from `#!/usr/bin/env bash` through the last line.
2. Switch to the Ubuntu guest terminal as your named lab administrator. Run `cd ~/linux-server-security-hardening`. If the editor says a directory is missing, check the workspace setup in Section 4.5.

### If you use nano

1. Run `nano scripts/security-audit.sh` for the audit, or `nano tests/security-tests.sh` for the automated test.
2. Paste one complete copy of the script.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to exit.

### If you use vi

1. Run `vi scripts/security-audit.sh` for the audit, or `vi tests/security-tests.sh` for the automated test.
2. Press **i**, then paste one complete copy of the script.
3. Press **Esc**, type **:wq**, and press **Enter** to save and exit.

### Check and run the saved file

1. Run `bash -n scripts/security-audit.sh` or `bash -n tests/security-tests.sh`, using the filename you saved. A quiet syntax check means Bash parsed the file. Fix any reported error before continuing.
2. Follow the permission step in the book. Use the run command in the table at the matching chapter step.
3. For the automated test, add `--key-only` only if you chose the key-only policy in Section 4.9. Check the results against the policy you actually applied. Keep raw audit output private.

## Find the file for your current step

| Book step | What to open | Where to use it |
| --- | --- | --- |
| §4.5, Step 3 | [Record system health](commands/record-system-health.md) | Paste the complete block into Bash from your guest workspace after creating `evidence/`. |
| §4.9 and §4.11 | [SSH configuration snippets](#ssh-configuration-snippets) | Paste into the project drop-in when the chapter opens it with `sudoedit`. |
| §4.14 · Automating Security Baseline Checks | [Security audit script](scripts/security-audit.sh) | Save as `scripts/security-audit.sh`, then run `sudo bash scripts/security-audit.sh`. |
| §4.19 · Build the Automated Security Test | [Security test script](tests/security-tests.sh) | Save as `tests/security-tests.sh`, then run `sudo env LC_ALL=C bash tests/security-tests.sh`. |

### SSH configuration snippets

Use the book’s Section 4.9 to confirm a fresh key-based login and back up the current configuration before opening its project drop-in. Keep the VM console and the working administrator session open. Copy this block at the book’s **Protect the login path** step.

~~~text
PermitRootLogin no
PubkeyAuthentication yes
X11Forwarding no
~~~

Add these two lines only if you chose the book’s key-only exercise.

~~~text
PasswordAuthentication no
KbdInteractiveAuthentication no
~~~

At Section 4.11, add the following line to the same drop-in. Follow the book’s syntax and effective-policy checks before reloading. Verify access from a new workstation session.

~~~text
MaxAuthTries 3
~~~

## Check your terminal before changing or testing access

- **SSH and firewall (§4.9–4.11):** Edit and validate from the guest console. Use a separate workstation session to test a fresh key-based login. Keep your original session and console available until that check succeeds. For the firewall rule, use the SSH port listening inside the guest. A forwarded port on your workstation can differ.
- **SSH syntax exercise (§4.16, Lab 1):** Keep the commands in the same guest shell so `ssh_test` still refers to your temporary file. The syntax error is expected in that exercise. Follow the book to remove the copy.
- **HTTP filtering (§4.16, Lab 2):** Enter firewall commands on the guest. Run the HTTP request from the separate lab client. Replace `CLIENT_IP` with the client address as seen by the guest and `SERVER_IP` with the guest address reachable from that client. The printed delete command matches the rule by its client address and port, so use the same address you entered when adding it.
- **Cleanup (§4.20):** Decide whether you’re restoring the pre-project snapshot or keeping the hardened guest before running removal commands. Save your portfolio notes outside the guest first.

## Check the starting state for the failure labs

- **§4.16, HTTP filtering:** If the temporary rule is in place but the client still cannot connect, first check that the service is listening on the guest, then check that the client reaches that guest address. An active listener alone cannot establish that traffic reaches the firewall. If your lab has no separate client, record the listener and rule checks and leave the client reachability result open.
- **§4.16, SSH directory permissions:** Before creating `securitytest`, the account and group lookups should return no entry and the home path should be absent. If any already exists, stop and inspect your baseline before changing its permissions. Only include that account in cleanup if you created it during this exercise.

### §4.9 · When the SSH setting you saved differs from the effective policy

Check both results before reloading. A quiet syntax check means OpenSSH can read the configuration. The effective-policy check tells you which values it will use. If a value differs from the book, check the existing include files and any connection-specific rules from the guest console. Keep the working login available and resolve the mismatch before reloading.

### §4.13 · When the authentication log file is absent

Use the journal command in the chapter on the guest. To confirm logging with a known event, send the chapter’s tagged test message and query the same tag on that guest. The tagged event verifies log collection. Use the SSH-specific query to check actual SSH events.
