# Project 02 · Linux Server Security Hardening

Follow **Chapter 4** of *Linux Through Projects*. You’ll harden an isolated Ubuntu server and check that an authorized administrator can still reach it. Use the book for the actual SSH and firewall settings, failure exercises, and rollback commands.

Think of the three checks as answering different questions. The baseline records what was there before you changed anything. The audit and tests check the settings on the server. A new SSH session from the lab client checks whether an administrator can actually get through after the changes.

## 1. Prepare your lab

1. Open the VM console so you have a way back in if a network setting interrupts SSH. Take the recovery point described in Chapter 4.
2. Sign in as the named lab administrator and capture the baseline in Section 4.5 before changing settings. Follow the chapter in order. When you change SSH or the firewall, keep your current session open and test a fresh connection from the designated client before closing it.
3. At each script step, check you’re on the Ubuntu server and in the workspace from Section 4.5:

   ~~~bash
   hostname
   whoami
   cd ~/linux-server-security-hardening
   pwd
   ls -d scripts tests evidence
   ~~~

## 2. Use the companion files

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

### Script downloads

| When you reach this step in Chapter 4 | File to open on GitHub | Save it in the lab as |
| --- | --- | --- |
| 4.14 · Automating Security Baseline Checks | [Security audit script](scripts/security-audit.sh) | scripts/security-audit.sh |
| 4.19 · Build the Automated Security Test | [Security test script](tests/security-tests.sh) | tests/security-tests.sh |

### Copy the script into the correct file

1. Open the script from the table on GitHub, select **Raw**, and copy the full file, starting with **#!/usr/bin/env bash**.
2. On the lab VM, open the matching destination. For the audit script, run **nano scripts/security-audit.sh** or **vi scripts/security-audit.sh**. For the test script, use **tests/security-tests.sh** in place of the audit path.
3. In **nano**, paste the script, press **Ctrl+O**, then **Enter** to save, and **Ctrl+X** to exit. In **vi**, press **i**, paste the script, press **Esc**, type **:wq**, and press **Enter**. If the file already has content, review it and replace it with one complete copy.

### Run the audit at Section 4.14

~~~bash
bash -n scripts/security-audit.sh
chmod u+x scripts/security-audit.sh
sudo bash scripts/security-audit.sh
~~~

Check the report against the baseline you recorded. Follow Chapter 4 to save the report privately and interpret the results. Audit output can contain account or network details, so review it before sharing.

### Run the automated security test at its chapter step

~~~bash
bash -n tests/security-tests.sh
chmod u+x tests/security-tests.sh
sudo env LC_ALL=C bash tests/security-tests.sh
~~~

For the **key-only** policy in Section 4.9, add `--key-only` to the run command after checking syntax and setting permissions. This option also checks that password and keyboard-interactive SSH authentication are disabled.

~~~bash
sudo env LC_ALL=C bash tests/security-tests.sh --key-only
~~~

Run the test after configuring the controls in the chapter. Keep your script results with your private lab evidence. Both scripts use Bash. A successful **bash -n** shows that Bash could parse the file. The script’s output and the chapter’s checks tell you how the configured system behaves.

## 3. Verify your result

1. Compare the audit with the baseline. Confirm that the effective SSH settings and firewall state match the policy you chose. If a test reports a failure, investigate the setting or check before changing the system.
2. From the designated client, make a **new authorized SSH connection** and verify the expected permitted and blocked traffic in Chapter 4. This distinguishes a working server configuration from a working connection across the network.
3. Follow the chapter’s failure and recovery steps, then run the checks again. Save sanitized results before choosing the cleanup route in Section 4.20.
