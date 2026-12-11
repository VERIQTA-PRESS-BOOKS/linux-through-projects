# Chapter 3 copyable listings

Use this page with Chapter 3 of *Linux Through Projects*. Open the matching step in the book for the setup, execution order, expected results, and cleanup.

## 3.6 Step 1 · Check for name conflicts

Use the Ubuntu lab terminal as your named administrator. To run the check now, paste both loops from the block below at your Bash prompt. To save the check as a script, first run `cd ~/linux-user-access-management` and choose one editor.

### If you use nano

1. Run `nano scripts/check-lab-names.sh`.
2. Type `#!/usr/bin/env bash` on the first line. Press **Enter**, then paste both loops from the block below.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to exit.

### If you use vi

1. Run `vi scripts/check-lab-names.sh`.
2. Press **i**. Type `#!/usr/bin/env bash` on the first line. Press **Enter**, then paste both loops from the block below.
3. Press **Esc**, type `:wq`, then press **Enter** to save and exit.

### Check and run the saved script

1. Run `bash -n scripts/check-lab-names.sh`. If Bash reports an error, check that you copied both complete loops.
2. Run `bash scripts/check-lab-names.sh`. This method needs no execute permission. For direct execution instead, run `chmod u+x scripts/check-lab-names.sh`, then `./scripts/check-lab-names.sh`.
3. Enter your lab administrator password if sudo prompts you. If the check reports a conflict or an error, resolve it using Section 3.6 before creating any accounts or groups.

### Copy both loops

~~~bash
for group in developers operations auditors; do
    if getent group "$group" >/dev/null; then
        printf 'Group already exists: %s\n' "$group"
    fi
done

for user in alice bob carol david erin; do
    if getent passwd "$user" >/dev/null ||
       getent group "$user" >/dev/null ||
       sudo test -e "/home/$user" ||
       sudo test -L "/home/$user"; then
        printf 'Existing account, group, or home path: %s\n' "$user"
    fi
done
~~~

## 3.6 Step 4 · Verify the five lab accounts

After the account creation commands in Step 4, paste this entire block at the Bash prompt in your Ubuntu VM as the named lab administrator. Press Enter if the last line is still waiting. Check that each account has an identity record and the expected home directory. If an account is missing, follow Step 4 before moving on.

~~~bash
for user in alice bob carol david erin; do
    id "$user"
    getent passwd "$user"
    ls -ld "/home/$user"
done
~~~

## 3.11 · Sudo policy line

Paste this line into the file opened by the book’s `visudo` step.

~~~sudoers
%operations ALL=(root) /usr/bin/systemctl --no-pager status ssh.service, /usr/bin/systemctl restart ssh.service
~~~

## 3.12 · Workstation SSH command

Use the key path and guest address from the book.

~~~bash
ssh -i "$key" -o IdentitiesOnly=yes -o PreferredAuthentications=publickey -o HostKeyAlgorithms=ssh-ed25519 alice@GUEST_IP
~~~

## 3.13–3.15 · Script downloads

| Book section | Download |
| --- | --- |
| 3.13 · Provisioning | [provision-lab-user.sh](scripts/provision-lab-user.sh) |
| 3.14 · Auditing | [access-audit.sh](scripts/access-audit.sh) |
| 3.15 · Access tests | [test-access.sh](tests/test-access.sh) |
