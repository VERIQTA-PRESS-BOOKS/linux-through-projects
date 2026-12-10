# Chapter 3 copyable listings

Use this page with Chapter 3 of *Linux Through Projects*. Open the matching step in the book for the setup, execution order, expected results, and cleanup.

## 3.6 Step 1 · Check for name conflicts

Copy both loops together at the name-check step. See the [editor option](README.md#section-36-step-1--check-for-name-conflicts) if you want to save them to a file.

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
