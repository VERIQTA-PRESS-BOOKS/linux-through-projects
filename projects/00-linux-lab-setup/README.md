# Project 00 · Set up your Linux lab

Use this setup guide with Chapters 1 and 2 of *Linux Through Projects*. Choose one route to start. Open the chapter for the project you plan to build and check its host count, operating system, network and storage requirements before creating machines. When your lab passes the readiness checks below, continue with the book's project walkthrough.

| Your computer or lab | Choose this route | When to choose a different route |
| --- | --- | --- |
| Windows with WSL 2 | [Ubuntu on WSL](#windows--ubuntu-on-wsl-2) for compatible shell, Bash, package and file exercises | Use independent VMs for exercises that require a real guest reboot, separate consoles, snapshots, disks, multiple network segments or independent client checks. |
| macOS | [Ubuntu Server in UTM](#macos--ubuntu-server-in-utm) | Use a compatible cloud image if the project requires a distribution or CPU architecture you cannot virtualize locally. |
| Linux desktop | [Ubuntu Server with KVM and virt-manager](#linux--ubuntu-server-with-kvm-and-virt-manager) | Use separate lab guests for system changes and failure exercises. |
| Any computer with AWS access | [Linux on Amazon EC2](#aws--linux-on-amazon-ec2) | Use local VMs if the exercise needs hypervisor console or adapter behavior specific to the book's local lab. |

## Start with one machine

For your first run, prepare one guest and confirm you can sign in, use sudo, and reach its package repository. Then add the other hosts your chapter calls for. Write down which terminal is on your own computer and which is inside the guest. On Windows, the setup commands run in PowerShell and the Linux checks run in Ubuntu. On AWS, use the console for cloud resources and the guest shell for Linux commands.

## AWS · Linux on Amazon EC2

![AWS lab setup sequence: account, cost check, network, instance, connection](images/aws-setup.svg)

### 1. Set up your AWS account and sign-in

1. Open the [AWS Console](https://console.aws.amazon.com/). If you need an account, choose the signup option and finish email verification, the payment setup AWS presents, and any additional account verification. Some resources can incur charges even if your account has credits.
2. Sign in once as the account owner to protect the account. Open **Security credentials → Multi-factor authentication** and register an MFA device. Save your account recovery information somewhere private.
3. Use an administrator identity separate from the root account for the lab. For an account you manage, open **IAM Identity Center → Enable** if it is not already set up. In **Users**, add your day-to-day user and complete the invitation. In **AWS accounts**, select your lab account, choose **Assign users or groups**, pick that user, and assign a permission set approved for lab administration. Use the AWS access portal URL shown in IAM Identity Center to sign in as that user for the remaining steps. If someone else manages the account, ask them for the approved sign-in identity and permissions for the lab. Sign in with that identity before creating resources.
4. From the menu in the top corner, choose a Region. Write it down. Keep the same Region open when you create the VPC, launch EC2 instances, or look for storage during cleanup.

**Checkpoint:** You can sign in to the console with your lab identity, and the console shows the Region you selected.

### 2. Plan the cost before you launch

1. Start with **one instance**. Note its operating system, expected hours, instance type and disk size. For larger chapters, use the book's host inventory to count the instances that must be online together.
2. Check the proposed charges for the instance, RHEL if applicable, EBS storage, and public IPv4. Include snapshots, NAT gateways, endpoints, or data transfer only if your design uses them. Use the [AWS Pricing Calculator](https://calculator.aws/) if you want a written estimate.
3. In **Billing and Cost Management → Budgets**, create a cost budget, enter an amount you can accept, set an alert threshold, and add an email address you check. A budget alert is a notification, so you still need to stop or terminate resources yourself.
4. Pick a tag such as **Project = LTP-00** and a clear instance name such as **ltp-00-ubuntu**. Use them to identify the resources at cleanup.

**Checkpoint:** You have an estimate, a budget alert, and a plan for when to shut down the lab.

### 3. Build the network for one practice server

1. Search for **VPC** in the AWS console. Choose **Your VPCs → Create VPC → VPC and more**.
2. Name it **ltp-lab**. Select a private IPv4 CIDR that doesn't overlap another network you use. For an isolated example, use **10.42.0.0/16** if it is available.
3. Choose **one Availability Zone**, **one public subnet**, **zero private subnets**, **no NAT gateway**, and **no VPC endpoints**. Keep DNS resolution and DNS hostnames enabled. Review the preview and create the VPC.
4. Open the public subnet's associated route table. Look for a default IPv4 route, **0.0.0.0/0**, to the VPC's internet gateway. Write down the VPC and subnet names.
5. In **EC2 → Security Groups → Create security group**, name it **ltp-ssh-admin** and select your new VPC. Add **SSH**, **TCP 22**, source **My IP**. Verify that the source is your own public IPv4 address with **/32**. If you choose **Custom** instead of **My IP**, enter the public IPv4 address of the internet connection your computer is using, followed by **/32** (for example, **203.0.113.10/32**). Replace the example with your address. This field is for your computer’s public IP. Leave other inbound rules closed for this first guest.
6. If your public IP changes, replace the rule with the current IP. For a browser connection through EC2 Instance Connect, use the separate source rule explained under that method below.

**Checkpoint:** You have a public subnet with an internet gateway route and a security group for your chosen SSH path. This is the first-guest network. For multi-host chapters, keep internal traffic on private IPs and add only the flows the chapter requires.

### 4. Launch your Linux guest

1. Open **EC2 → Instances → Launch instances**. Enter your name and project tag.
2. Under **Application and OS Images**, choose the official Ubuntu Server 24.04 LTS image for Ubuntu labs. For the Chapter 25 RHEL route, choose a subscription-included RHEL 9 image from the official listing. Check the publisher, architecture, and price displayed. An AMD64 or x86_64 image requires a matching instance type. ARM64 requires an ARM instance type.
3. Under **Instance type**, select one that meets the chapter's CPU and memory needs. Review its pricing before moving on.
4. Under **Key pair**, select a key you own or choose **Create new key pair**. Choose **PEM** for macOS Terminal, OpenSSH, or WSL. Choose **PPK** if you only plan to use PuTTY. You can also convert a PEM to PPK in PuTTYgen. Store the downloaded private key in a folder only you can access, outside Git and any shared folder. Keep it available for later sign-ins.
5. Under **Network settings → Edit**, choose the lab VPC and public subnet. Enable **Auto-assign public IP** for this direct-SSH example and select the security group you made. If the chapter uses a private instance, use the chapter's private access route instead.
6. Under **Configure storage**, choose the disk size the chapter calls for. Check whether the root volume deletes on termination. Review the launch summary, then choose **Launch instance**.
7. Open the new instance's details. Wait for it to be **Running** and the status checks to pass. Record the instance ID, its public address, private address and image username. Ubuntu normally uses **ubuntu** and RHEL normally uses **ec2-user**. Confirm the image's username under **Connect**.

**Checkpoint:** The console shows a healthy running guest and you know the address, username, and key you intend to use.

### 5. Connect and check the machine you reached

1. Pick one method in [the SSH client table below](#connect-to-aws-from-your-terminal-or-ssh-client).
2. Open the connection and check the server fingerprint. In the EC2 console, select your instance and choose **Actions → Monitor and troubleshoot → Get system log**. If the image publishes the host fingerprint there, compare the entry for the same key type shown by your client. If the fingerprint is absent, use a trusted management or console path to confirm it before accepting.
3. In the remote shell, run the guest checks in [Confirm that you reached the right guest](#confirm-that-you-reached-the-right-guest). On Ubuntu run **sudo apt update** to check package access, or use **sudo dnf makecache** on RHEL. Keep working from the guest only after you know which machine you reached.
4. Follow the chapter when adding more hosts. Keep administrative access restricted and use private addresses between lab machines. For Chapter 25, follow **Optional AWS EC2 lab setup** and verify forward and reverse DNS and time synchronization before installing IdM.

| If you see this | Check this first |
| --- | --- |
| Connection timed out | Running state, public IPv4, subnet route, current **My IP** rule and whether your network permits TCP 22. |
| Permission denied (publickey) | Image username, instance key pair and selected private key. |
| Host key changed | Verify whether the guest was replaced and confirm its new fingerprint through a trusted path. |
| Packages cannot download | DNS and egress from that guest. For RHEL check repository availability with **sudo dnf repolist**. |
| A private service is unreachable | Destination private IP, whether the service listens, and both AWS security group and guest firewall rules. Test from the chapter's designated source host. |

### 6. Clean up after you finish the project

![AWS cleanup sequence: save evidence, terminate lab VMs, check resources and billing](images/aws-cleanup.svg)

1. Finish the chapter's cleanup and save your sanitized results. Confirm the Region, project tag, and instance IDs before deleting anything.
2. In **EC2 → Instances**, select only the disposable instances for this lab. Use **Instance state → Terminate instance** when you no longer need their disks. **Stop** is for a machine you intend to keep and can leave storage charges in place.
3. In **EC2 → Volumes** and **Snapshots**, check for lab storage you no longer need. In **Elastic IPs**, release only addresses allocated to this lab after confirming no other system uses them.
4. In the **VPC** console, check the lab for any NAT gateways or endpoints you added for later exercises. Delete only lab-owned resources you have finished using. If you want to remove the VPC, remove its lab dependencies first.
5. Recheck your resource list and Billing and Cost Management. Cost data may take time to appear. Keep your budget alert active if you plan to return to AWS.

## Connect to AWS from your terminal or SSH client

![SSH path from your laptop through the EC2 security group to the Linux guest](images/ssh-path.svg)

Your laptop runs the SSH client. The Linux commands you type after signing in run on the EC2 instance. This means you can use the same laptop for a single Ubuntu guest or for a larger lab with separate cloud machines. Choose local VMs when they meet the chapter's requirements. Choose cloud hosts when you need more CPU, memory, disk, or independent machines than your computer can provide.

| Your computer | Options |
| --- | --- |
| macOS | [Terminal with OpenSSH](#macos-terminal-with-openssh), [Termius](#macos-termius), or [EC2 Instance Connect](#browser-ec2-instance-connect) |
| Windows | [PuTTY](#windows-putty), [MobaXterm](#windows-mobaxterm), [OpenSSH in Ubuntu on WSL](#windows-ubuntu-on-wsl-with-openssh), Windows Terminal with OpenSSH as described above, or [EC2 Instance Connect](#browser-ec2-instance-connect) |

**Where to enter the EC2 public IP:** In **EC2 → Instances**, select your instance and copy **Public IPv4 address** from its details. Replace **PUBLIC_IPV4** in the example commands with that address, or paste it into the **Host** or **Remote host** field in your SSH app. This is the instance’s public IP. The security group’s **My IP** field uses your computer’s public IP instead.

For direct SSH, collect the **public IPv4 address or DNS name**, the **image username**, and the **private key for the EC2 key pair selected at launch**. The usual image usernames are **ubuntu** for Ubuntu and **ec2-user** for RHEL. Check the EC2 Connect tab for the image you selected. Use TCP port 22 unless your project says otherwise. The security group must permit SSH from your current public address. Check the server fingerprint against a trusted source before accepting it in any client.

### What ubuntu@PUBLIC_IPV4 means

Read this as “sign in as the user **ubuntu** on this EC2 machine.”

1. **ubuntu** is the login name on the remote Ubuntu guest. For a RHEL guest, the standard image usually uses **ec2-user**. Confirm the username under **EC2 → Instances → select your instance → Connect**.
2. **@** separates the login name from the machine address. Leave it in the command, with no spaces on either side.
3. **PUBLIC_IPV4** is a placeholder. In **EC2 → Instances**, select your running guest and copy its **Public IPv4 address** from the details panel. Paste that address in place of **PUBLIC_IPV4**. Use the EC2 address here. Your laptop’s public address goes in the security group source rule.

For example, if your Ubuntu guest’s public address were **203.0.113.25**, you would type:

~~~bash
ssh -i "$HOME/.ssh/ltp-aws.pem" ubuntu@203.0.113.25
~~~

**203.0.113.25 is an example only.** Use the address shown for your instance, and replace the key path if your PEM file is stored elsewhere. In a graphical SSH app, put **ubuntu** in the **Username** field and the address alone in **Host** or **Remote host**.

### macOS Terminal with OpenSSH

1. Open **Applications → Utilities → Terminal**. Run **ssh -V** to confirm OpenSSH is available.
2. Put the PEM key in a folder you control. In Terminal, replace the sample path, username and host with your own. Keep the quotes if the path contains spaces.

   ~~~bash
   chmod 600 "$HOME/.ssh/ltp-aws.pem"
   ssh -i "$HOME/.ssh/ltp-aws.pem" ubuntu@PUBLIC_IPV4
   ~~~

3. Verify the fingerprint when prompted. After login, run the guest checks below. Type **exit** to return to your Mac.

### macOS Termius

1. Install Termius from its official site. In **Keychain**, import the private key for your lab. Use a local storage option if available, or choose Terminal if you prefer to keep the key out of an app's synchronization service.
2. Create a host entry. Set a recognizable label, the EC2 public address, port **22**, and the image username. Select the imported key as the SSH credential.
3. Connect, compare the host fingerprint with your trusted copy, then run the guest checks below. If authentication fails, check that the host entry uses the intended key and username. [Download Termius](https://termius.com/download)

### Windows PuTTY

1. Install the [PuTTY suite](https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html). If you already have a **.ppk** for this instance, use it. If you have a **.pem**, open **PuTTYgen → Load**, select **All Files** if needed, open the PEM, and use **Save private key** to write a PPK. Changing the file extension does not convert the key.
2. Open PuTTY. In **Session**, set the public address, port **22**, and connection type **SSH**. In **Connection → Data**, set the image username, or enter it when prompted.
3. Under **Connection → SSH → Auth → Credentials**, browse for the **.ppk**. Select **Open**, confirm the server fingerprint, and run the guest checks.

### Windows MobaXterm

1. Open MobaXterm and select **Session → SSH**. In **Remote host**, enter the public address. Enable **Specify username**, enter the image user, and use port **22**.
2. Open **Advanced SSH settings**, enable **Use private key**, and select the lab PEM or PPK file. If the key is rejected, verify that the selected file is the private key paired with the instance.
3. Start the session. Verify the server fingerprint and run the guest checks. Keep connection sharing and forwarding features off unless a chapter specifically needs them. [Download MobaXterm](https://mobaxterm.mobatek.net/download.html)

### Windows Ubuntu on WSL with OpenSSH

1. Open Ubuntu from the Start menu. Run **ssh -V**. If needed, install the **openssh-client** package in Ubuntu.
2. Copy the PEM from Windows into your Linux home directory with private permissions. Replace the sample Windows user, image user and address below. Keeping the working copy in the WSL home directory lets Linux enforce its file permissions.

   ~~~bash
   mkdir -p -m 700 "$HOME/.ssh"
   install -m 600 "/mnt/c/Users/WINDOWS_USER/Downloads/ltp-aws.pem" "$HOME/.ssh/ltp-aws.pem"
   ssh -i "$HOME/.ssh/ltp-aws.pem" ubuntu@PUBLIC_IPV4
   ~~~

3. Confirm the EC2 fingerprint and run the guest checks. After **exit**, you are back in your local WSL shell.

### Browser EC2 Instance Connect

1. In the EC2 console, choose the Region, select the running guest, and open **Connect → EC2 Instance Connect**. Check that the image supports Instance Connect, the required guest software is installed, and your AWS identity has permission to connect.
2. For the console's public-IP method, the instance needs a public address and inbound SSH from the regional EC2 Instance Connect service. The direct-SSH **My IP** rule alone does not allow this browser path. Use AWS's documented regional managed prefix list where available. A private instance instead needs the configured private connection path, such as an EC2 Instance Connect Endpoint, with its own prerequisites. Avoid opening SSH to everyone.
3. Confirm the image username and choose **Connect**. A browser shell opens when the prerequisites are met. Use the guest checks below.

### Confirm that you reached the right guest

~~~bash
hostname
whoami
cat /etc/os-release
ip -brief address
~~~

Compare the hostname, account, OS and private address with the role you wrote down before launch. For a larger lab, use distinct session labels such as ADMIN01 or WEB01 and repeat the check in each terminal before applying the chapter's commands. A successful connection to one instance does not verify the required paths between the other guests.

## macOS · Ubuntu Server in UTM

1. In **About This Mac**, identify Apple silicon or Intel. Download the Ubuntu Server 24.04 LTS ARM64 ISO for Apple silicon or AMD64 for Intel. [Download UTM](https://mac.getutm.app/) and install it. [Ubuntu Server downloads](https://ubuntu.com/download/server)
2. In UTM, create a Linux VM using hardware virtualization with the matching ISO. Assign CPU, RAM and disk space using the chapter's requirements. Keep the VM console available.
3. Boot the installer. Confirm the destination is the VM's virtual disk, create a named administrator, and install OpenSSH when the selected chapter requires it. Eject the ISO and reboot into the installed system.
4. Start with shared networking for package downloads. If the chapter requires independent machines or an isolated service network, create the required guests and use the matching virtual network mode. Verify reachability from each intended guest. Copy or checkpoint the clean VM using a recovery method supported by your UTM setup, then verify that you can boot the recovery copy before using it in a failure exercise.

## Linux · Ubuntu Server with KVM and virt-manager

1. Confirm your host supports hardware virtualization and can run KVM. On an Ubuntu desktop host, install the virtualization tools with the package manager:

   ```bash
   sudo apt update
   sudo apt install qemu-kvm libvirt-daemon-system virt-manager
   ```

2. Open Virtual Machine Manager and connect to the system QEMU/KVM session. Create a guest from the Ubuntu Server 24.04 LTS ISO that matches your host CPU. Size the VM for the chapter. Install Ubuntu on the guest's virtual disk, then reboot and confirm console access.
3. Use the default NAT network for the first guest when appropriate. For multi-host work, create or select the chapter's private lab network and attach each guest as required. Check guest names, addresses, reachability and recovery points before starting. On other Linux distributions, follow the host distribution's libvirt setup.

### Finish an Ubuntu Server installation on macOS or Linux

At the installer, choose your language and keyboard, then confirm the network and the VM's target disk. In the profile step, choose a hostname and create the named user you will use to administer the guest. Select OpenSSH Server if the chapter needs remote administration. Finish the install, eject the virtual ISO, and sign in at the guest console. Password typing at the Linux prompt can be invisible. Use the account and password you just created.

Check the guest address with **ip -brief address**. Use your hypervisor's network settings to confirm how the host reaches the guest. If the network only supports a forwarded SSH port, configure a loopback-only host port mapped to guest TCP 22 and connect to that host port, subject to the hypervisor's documentation. For a chapter that requires communication between guests, put the guests on the same intended private lab network and test from the separate client described in the book.

If the installer will not boot, check that the ISO matches the guest CPU architecture and that it is attached as boot media. If your Linux host cannot open the KVM system connection, check hardware virtualization and libvirt access using your distribution's guide. If the VM keeps returning to the installer, detach the ISO and boot from its virtual disk.

## Windows · Ubuntu on WSL 2

1. In PowerShell, check whether Ubuntu is already installed. If needed, open PowerShell as Administrator and install Ubuntu 24.04:

   ```powershell
   wsl --list --verbose
   wsl --list --online
   wsl --install -d Ubuntu-24.04
   ```

2. Restart Windows if prompted. Open the distribution and create your Linux user. Run `wsl --list --verbose` in PowerShell and confirm version 2. Use the exact distribution name listed if it differs.
3. Store lab work under your Linux home directory. Where an exercise calls for systemd, check the PID 1 command below. If PID 1 is not systemd, use the systemd steps below.
4. For a guest reboot, independent network and storage exercises, or a chapter with several hosts, use full VMs. Reopening WSL does not demonstrate the book's VM recovery checks.

On first launch, Ubuntu asks you to create a Linux username and password. To reopen it later from PowerShell, use **wsl -d Ubuntu-24.04** or replace the name with the one from **wsl --list --verbose**. To open the Linux home directory in the shell, run **cd ~** from Ubuntu. If WSL setup says virtualization is unavailable, confirm that your computer supports it and that it is enabled, then follow. For systemd, check PID 1 first. If it is not systemd, update WSL and follow the linked systemd guide to set **systemd=true** in the **[boot]** section of **/etc/wsl.conf** before restarting WSL.

## Readiness checks before you open the project

Run these commands inside each guest you will use:

```bash
cat /etc/os-release
uname -m
hostname
id
sudo -v
ip -brief address
ip route
ps -p 1 -o comm=
df -h /
```

- Confirm the distribution, architecture and free disk space against the chapter. Record the host role, address and account.
- Verify how you reach each guest before changing authentication or firewall settings. For a multi-host project, test from the designated client or admin host.
- Confirm the lab network is separate from any real service and establish the recovery method the chapter requires. Keep an administrative console available where the platform supports one.
- Open Chapter 2 for the workflow and [choose your project](../../docs/project-index.md). For Project 01, start with Chapter 3 and use its [companion scripts](../01-linux-user-and-access-management-system/README.md) at the indicated sections.
