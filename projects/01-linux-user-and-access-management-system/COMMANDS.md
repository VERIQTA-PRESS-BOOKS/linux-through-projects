# Chapter 3 command and file finder

Keep Chapter 3 open beside this page. Find the same section and step below. Copy one block at a time and use the book’s checks before moving on. Use the guest administrator unless a step identifies another account or machine.

- [3.1 Project Introduction and Engineering Scenario](#31-project-introduction-and-engineering-scenario)
- [3.2 Project Requirements and Learning Objectives](#32-project-requirements-and-learning-objectives)
- [3.3 Understanding Linux Identity and Authorization](#33-understanding-linux-identity-and-authorization)
- [3.4 Designing the VERIQTA Access Management Architecture](#34-designing-the-veriqta-access-management-architecture)
- [3.5 Preparing the Administration Server](#35-preparing-the-administration-server)
- [3.6 Creating Departmental Users and Groups](#36-creating-departmental-users-and-groups)
- [3.7 Managing User Accounts and Password Policies](#37-managing-user-accounts-and-password-policies)
- [3.8 Designing Shared Departmental Directories](#38-designing-shared-departmental-directories)
- [3.9 Configuring Ownership and Standard Permissions](#39-configuring-ownership-and-standard-permissions)
- [3.10 Implementing Special Permissions and Access Control Lists](#310-implementing-special-permissions-and-access-control-lists)
- [3.11 Delegating Administrative Privileges with Sudo](#311-delegating-administrative-privileges-with-sudo)
- [3.12 Establishing Secure SSH Access](#312-establishing-secure-ssh-access)
- [3.13 Automating User Provisioning and Deprovisioning](#313-automating-user-provisioning-and-deprovisioning)
- [3.14 Implementing Access Auditing](#314-implementing-access-auditing)
- [3.15 Testing Authorized and Unauthorized Operations](#315-testing-authorized-and-unauthorized-operations)
- [3.16 Simulating Access Management Failures](#316-simulating-access-management-failures)
- [3.17 Diagnosing Permission and Authentication Problems](#317-diagnosing-permission-and-authentication-problems)
- [3.18 Production Considerations and Final Validation](#318-production-considerations-and-final-validation)
- [3.19 Independent Engineering Challenge and Portfolio Evidence](#319-independent-engineering-challenge-and-portfolio-evidence)
- [3.20 Cleanup and Reflection](#320-cleanup-and-reflection)

## 3.1 Project Introduction and Engineering Scenario

Read this section in Chapter 3. There is no command to run here.

## 3.2 Project Requirements and Learning Objectives

Read this section in Chapter 3. There is no command to run here.

## 3.3 Understanding Linux Identity and Authorization

Run the checks from your guest terminal. The account name and IDs in the book are example output.

### Step 1. Read an account entry


~~~bash
head /etc/passwd
getent passwd "$(id -un)"
~~~

### Step 2. Check password metadata


~~~bash
sudo chage -l "$(id -un)"
ls -l /etc/shadow
~~~

### Step 3. Compare your primary and supplementary groups


~~~bash
head /etc/group
groups
id
~~~

## 3.4 Designing the VERIQTA Access Management Architecture

Read this section in Chapter 3. There is no command to run here.

## 3.5 Preparing the Administration Server

Use the named administrator in the Ubuntu lab. Confirm the guest and account before installing tools. The final block creates the project workspace.

### Step 1. Confirm the machine and account


~~~bash
grep '^VERSION_ID=' /etc/os-release
uname -m
hostname
id
sudo -v
sudo whoami
~~~

### Step 2. Install and check the project tools


~~~bash
sudo apt update
sudo apt install openssh-server tree acl
command -v tree getfacl
systemctl status ssh.socket ssh.service --no-pager
~~~

### Step 3. Create a place for your evidence


~~~bash
mkdir -p ~/linux-user-access-management/{docs,scripts,tests,screenshots,evidence}
cd ~/linux-user-access-management
touch README.md
touch docs/{access-model,security,troubleshooting,cleanup}.md
touch tests/test-access.sh
tree
~~~

## 3.6 Creating Departmental Users and Groups

Paste the two loops in Step 1 together into Bash and wait for the prompt to return. A clean lab prints no conflict messages. Resolve any conflict or error before Step 2. Create and verify Alice before creating the remaining users.

### Step 1. Check that the lab names are unused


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

### Step 2. Create and verify the team groups


~~~bash
sudo groupadd developers
sudo groupadd operations
sudo groupadd auditors
~~~


~~~bash
getent group developers
getent group operations
getent group auditors
~~~

### Step 3. Create Alice and check her account


~~~bash
sudo useradd -m -U -s /bin/bash -c "Alice Developer" alice
id alice
getent passwd alice
ls -ld /home/alice
~~~

### Step 4. Repeat for Bob, Carol, David, and Erin


~~~bash
sudo useradd -m -U -s /bin/bash -c "Bob Developer" bob
sudo useradd -m -U -s /bin/bash -c "Carol Operations" carol
sudo useradd -m -U -s /bin/bash -c "David Operations" david
sudo useradd -m -U -s /bin/bash -c "Erin Auditor" erin
~~~


~~~bash
for user in alice bob carol david erin; do
    id "$user"
    getent passwd "$user"
    ls -ld "/home/$user"
done
~~~

### Step 5. Assign supplementary team membership


~~~bash
sudo usermod -aG developers alice
sudo usermod -aG developers bob
sudo usermod -aG operations carol
sudo usermod -aG operations david
sudo usermod -aG auditors erin
~~~

### Step 6. Verify the access model before moving on


~~~bash
for user in alice bob carol david erin; do
    id "$user"
done

getent group developers
getent group operations
getent group auditors
~~~

## 3.7 Managing User Accounts and Password Policies

Use the guest administrator. Enter temporary passwords when prompted. Run the expiry calculation and the command that uses it in the same shell, then restore the policy before moving on.

### Step 1. Give the five lab users temporary passwords


~~~bash
sudo passwd alice
sudo passwd -S alice
~~~


~~~bash
sudo passwd bob
sudo passwd carol
sudo passwd david
sudo passwd erin
~~~


~~~bash
for user in alice bob carol david erin; do
    sudo passwd -S "$user"
done
~~~

### Step 2. Lock Bob’s password and restore it


~~~bash
sudo passwd -l bob
sudo passwd -S bob
~~~


~~~bash
sudo passwd -u bob
sudo passwd -S bob
~~~

### Step 3. Inspect and test Alice’s account expiration date


~~~bash
sudo chage -l alice
~~~


~~~bash
test_expiry=$(date -u -d '+30 days' +%F)
printf '%s\n' "$test_expiry"
~~~


~~~bash
sudo chage -E "$test_expiry" alice
sudo chage -l alice
~~~

### Step 4. Restore and verify the baseline


~~~bash
sudo chage -E -1 alice
sudo chage -l alice
sudo passwd -S bob
~~~

## 3.8 Designing Shared Departmental Directories

Inspect first. Stop if the project directory already exists, including as a symlink.


~~~bash
sudo ls -ld -- /srv /srv/veriqta
~~~


~~~bash
sudo install -d -m 0700 -o root -g root /srv/veriqta
sudo mkdir /srv/veriqta/{development,operations,audit}
sudo tree -d /srv/veriqta
~~~

## 3.9 Configuring Ownership and Standard Permissions

Compare the ownership and modes shown by `stat` with the book before creating test files.


~~~bash
sudo chown root:developers /srv/veriqta/development
sudo chown root:operations /srv/veriqta/operations
sudo chown root:auditors /srv/veriqta/audit
sudo chmod 2770 /srv/veriqta/development /srv/veriqta/operations
sudo chmod 2750 /srv/veriqta/audit
sudo chmod 0711 /srv/veriqta
sudo stat -c '%a %U:%G %n' /srv/veriqta/{development,operations,audit}
~~~

## 3.10 Implementing Special Permissions and Access Control Lists

Run the blocks in order. The first write test for Bob is expected to fail. Keep the ACL experiment blocks in the same shell so `acl_dir` still names the temporary directory.

### Step 1. Separate group inheritance from write access


~~~bash
sudo -u alice bash -c 'umask 027; echo "Alice initial" > /srv/veriqta/development/project.txt'
sudo stat -c '%a %U:%G %n' /srv/veriqta/development/project.txt
~~~


~~~bash
sudo -u bob test -w /srv/veriqta/development/project.txt
printf 'status=%s\n' "$?"
~~~


~~~bash
sudo chmod 660 /srv/veriqta/development/project.txt
sudo -u bob bash -c 'echo "Bob update" >> /srv/veriqta/development/project.txt'
sudo -u alice cat /srv/veriqta/development/project.txt
~~~

### Step 2. Observe an access control list on a test file


~~~bash
acl_dir=$(mktemp -d)
chmod 711 "$acl_dir"
printf '%s\n' 'ACL demonstration' > "$acl_dir/example.txt"
chmod 600 "$acl_dir/example.txt"
setfacl -m u:erin:r-- "$acl_dir/example.txt"
getfacl -p "$acl_dir/example.txt"
sudo -u erin cat "$acl_dir/example.txt"
~~~


~~~bash
setfacl -x u:erin "$acl_dir/example.txt"
sudo -u erin test -r "$acl_dir/example.txt"
printf 'status=%s\n' "$?"
rm -- "$acl_dir/example.txt"
rmdir -- "$acl_dir"
~~~

## 3.11 Delegating Administrative Privileges with Sudo

Use the independent guest console and keep the administrator session open. Paste the policy line inside `sudo visudo -f /etc/sudoers.d/operations-lab`. Validate the policy as the administrator before entering Carol’s shell. The final block runs as Carol. Type `exit` to return to the administrator.

Before adding the policy, verify the tool and the proposed file.

~~~bash
command -v systemctl
sudo ls -ld /etc/sudoers.d/operations-lab
~~~


~~~sudoers
%operations ALL=(root) /usr/bin/systemctl --no-pager status ssh.service, /usr/bin/systemctl restart ssh.service
~~~


~~~bash
sudo visudo -cf /etc/sudoers
sudo -l -U carol
sudo -l -U david
~~~


~~~bash
id -un
sudo /usr/bin/systemctl --no-pager status ssh.service
sudo -l -- /usr/bin/id
~~~

## 3.12 Establishing Secure SSH Access

Use the guest console for the inspection and Alice’s authorization file. Paste only Alice’s public key into the editor. Save and exit the editor before running the permission checks. The final SSH command runs on your workstation. Replace `GUEST_IP` with your guest address and use the key path you set in the book. Compare the server fingerprint before accepting it.

On the guest console, record the listener and the server fingerprint.

~~~bash
sudo sshd -t
sudo ss -lnt
ip -br -4 addr
sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
~~~

Switch to Alice on the guest before the first listing.

~~~bash
sudo -iu alice
id -un
~~~


~~~bash
install -d -m 700 "$HOME/.ssh"
vim "$HOME/.ssh/authorized_keys"
chmod 600 "$HOME/.ssh/authorized_keys"
stat -c '%a %U %n' "$HOME/.ssh" "$HOME/.ssh/authorized_keys"
exit
~~~


~~~bash
ssh -i "$key" -o IdentitiesOnly=yes -o PreferredAuthentications=publickey -o HostKeyAlgorithms=ssh-ed25519 alice@GUEST_IP
~~~

After the workstation connects, check the guest hostname and confirm that the logged-in user is `alice`.

~~~bash
hostname
id -un
exit
~~~

## 3.13 Automating User Provisioning and Deprovisioning

Work from the project workspace. Use the linked script with the editor steps below or paste the book’s complete `cat` listing. Confirm that you created the disposable account and its home before running the removal block.

Open [`scripts/provision-lab-user.sh`](scripts/provision-lab-user.sh) and copy its complete contents into the file of the same name in your lab workspace. See [how to save and run a script](README.md#3-copy-and-run-a-script-in-your-lab-terminal).


~~~bash
bash -n scripts/provision-lab-user.sh
bash scripts/provision-lab-user.sh
~~~


~~~bash
sudo chage -E 1 labtemp01
sudo chage -l labtemp01
~~~


~~~bash
sudo userdel -r labtemp01
getent passwd labtemp01
sudo test ! -e /home/labtemp01
printf 'home check status=%s\n' "$?"
~~~

## 3.14 Implementing Access Auditing

Run the audit as the named administrator from the workspace. Compare its findings with the access model and the directory permissions in the book.

Open [`scripts/access-audit.sh`](scripts/access-audit.sh) and copy its complete contents into the file of the same name in your lab workspace. See [how to save and run a script](README.md#3-copy-and-run-a-script-in-your-lab-terminal).


~~~bash
bash -n scripts/access-audit.sh
bash scripts/access-audit.sh
~~~

## 3.15 Testing Authorized and Unauthorized Operations

Create the three test fixtures before running any checks. Run the two reads separately. Alice should see the sample data and Erin should get a permission error. Run the automated test from the workspace and expect ten PASS results.


~~~bash
sudo -u alice bash -c 'echo "development data" > /srv/veriqta/development/dev-data.txt'
sudo -u carol bash -c 'echo "operations data" > /srv/veriqta/operations/ops-data.txt'
sudo chmod 660 /srv/veriqta/{development/dev-data.txt,operations/ops-data.txt}
printf '%s\n' 'audit evidence' | sudo tee /srv/veriqta/audit/audit-data.txt >/dev/null
sudo chown root:auditors /srv/veriqta/audit/audit-data.txt
sudo chmod 640 /srv/veriqta/audit/audit-data.txt
~~~


~~~bash
sudo -u alice cat /srv/veriqta/development/dev-data.txt
sudo -u erin cat /srv/veriqta/development/dev-data.txt
~~~

Open [`tests/test-access.sh`](tests/test-access.sh) and copy its complete contents into the file of the same name in your lab workspace. See [how to save and run a script](README.md#3-copy-and-run-a-script-in-your-lab-terminal).


~~~bash
bash -n tests/test-access.sh
bash tests/test-access.sh
~~~

## 3.16 Simulating Access Management Failures

Use the guest console. Follow one exercise at a time and repeat the successful read after each restoration before introducing another fault. The SSH syntax exercise uses a temporary file. Run its cleanup in the same shell.

Wrong group. Apply the change, retry Alice’s read, and inspect.

~~~bash
sudo chgrp root /srv/veriqta/development
sudo -u alice cat /srv/veriqta/development/dev-data.txt
id alice
sudo stat -c '%a %U:%G %n' /srv/veriqta/development
~~~

Restore and retry the read.

~~~bash
sudo chgrp developers /srv/veriqta/development
sudo chmod 2770 /srv/veriqta/development
sudo -u alice cat /srv/veriqta/development/dev-data.txt
~~~

Missing membership. Apply the change, retry the read, and inspect.

~~~bash
sudo gpasswd -d alice developers
sudo -u alice cat /srv/veriqta/development/dev-data.txt
id alice
~~~

Restore the membership and verify the read.

~~~bash
sudo usermod -aG developers alice
sudo -u alice cat /srv/veriqta/development/dev-data.txt
~~~

Missing traversal. Apply the change and check the directory.

~~~bash
sudo chmod g-x /srv/veriqta/development
sudo -u alice cat /srv/veriqta/development/dev-data.txt
sudo stat -c '%A %a %n' /srv/veriqta/development
~~~

Restore traversal and verify the read.

~~~bash
sudo chmod 2770 /srv/veriqta/development
sudo -u alice cat /srv/veriqta/development/dev-data.txt
~~~


~~~bash
ssh_test=$(mktemp)
sudo cat /etc/ssh/sshd_config > "$ssh_test"
printf '\nDefinitelyNotARealSSHOption yes\n' >> "$ssh_test"
sudo sshd -t -f "$ssh_test"
~~~

After the expected error, remove the temporary copy and check the actual SSH configuration.

~~~bash
rm -- "$ssh_test"
sudo sshd -t
~~~

## 3.17 Diagnosing Permission and Authentication Problems

Find the symptom in the book before choosing a check.

Use only the checks that match the symptom in the book. Replace `USER` and `PATH` with the account and path you are investigating.

~~~bash
id USER
sudo namei -l PATH
sudo getfacl -p PATH
sudo -l -U carol
sudo visudo -cf /etc/sudoers
sudo journalctl -u ssh.service -u ssh.socket -b -n 30 --no-pager
~~~

## 3.18 Production Considerations and Final Validation

Use the access matrix in the book for final validation.

After restoring the lab, repeat the tests as the administrator from the workspace, then repeat the workstation key login from Section 3.12.

~~~bash
bash tests/test-access.sh
bash scripts/access-audit.sh
sudo -l -U carol
sudo -l -U david
sudo sshd -t
~~~

## 3.19 Independent Engineering Challenge and Portfolio Evidence

Read this section in Chapter 3. There is no command to run here.

## 3.20 Cleanup and Reflection

Save your portfolio outside the guest first. Read the book’s cleanup inventory before running any removal. Remove only resources you created, and answer each `rm -i` prompt after checking the path.

Inspect the current policy and file inventory.

~~~bash
sudo visudo -cf /etc/sudoers
sudo find /srv/veriqta -xdev -maxdepth 2 -print
~~~

Only after you’ve confirmed the lab drop-in, remove it and verify the policy.

~~~bash
sudo rm -- /etc/sudoers.d/operations-lab
sudo visudo -cf /etc/sudoers
~~~

Remove the confirmed sample files, one at a time.

~~~bash
sudo rm -i -- /srv/veriqta/development/project.txt
~~~


~~~bash
sudo rm -i -- /srv/veriqta/development/dev-data.txt
~~~


~~~bash
sudo rm -i -- /srv/veriqta/operations/ops-data.txt
~~~


~~~bash
sudo rm -i -- /srv/veriqta/audit/audit-data.txt
~~~

Remove the directories only after verifying they are empty.

~~~bash
sudo rmdir /srv/veriqta/{development,operations,audit} /srv/veriqta
~~~

Use the book to identify each disposable account, verify its home and remove it individually. Replace `USER` and `GROUP` below with one confirmed lab name at a time. Check group membership and dependencies before removing a group.

~~~bash
getent passwd USER
sudo userdel -r USER
getent passwd USER
~~~


~~~bash
getent group GROUP
sudo groupdel GROUP
getent group GROUP
~~~

Check the host after cleanup.

~~~bash
sudo ls -ld /srv/veriqta /etc/sudoers.d/operations-lab
sudo visudo -cf /etc/sudoers
sudo sshd -t
~~~
