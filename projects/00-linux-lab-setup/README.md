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

### 1. Plan the lab and its cost

Pick one AWS Region. List each host role, the image and CPU architecture it requires, and which hosts must be available at the same time. Use the chapter and Appendix B to size the guests and disks. For Chapter 25, use the chapter's RHEL 9 route and keep the prescribed IdM names, domain, and realm.

Use a dedicated lab account or an appropriately scoped identity in an account you control. Enable MFA, keep the root account for account administration, and avoid using production credentials or data in the lab. Estimate EC2, RHEL licensing, EBS, snapshots, IPv4 and data transfer before launching. Set an AWS Budget with alerts. Budget alerts can arrive after usage has accrued and should not be treated as a hard spending cap. [AWS Pricing Calculator](https://calculator.aws/) · [AWS Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html)

If this is your first AWS account, use the AWS signup flow, complete its verification and billing steps, then sign in to the console. Set up administrative access using [IAM Identity Center or an administrator role](https://docs.aws.amazon.com/IAM/latest/UserGuide/getting-started.html). Select your Region in the console header and keep it the same on the EC2, VPC and storage screens. Use the AWS account setup and billing pages to check your own plan and charges before launching.

### 2. Create the lab network

In the VPC console, create a dedicated VPC and subnet for the lab. Choose a CIDR that does not overlap your home network or other connected networks. Record your private address ranges. For a first single-host exercise using direct SSH, use a subnet with a route to an internet gateway and assign a public IPv4 address only to the host you need to reach. In EC2, create a lab security group with inbound TCP 22 restricted to your current public IP. Leave other inbound ports closed until a specific chapter requires a private flow.

For a multi-host exercise, keep the application, database and identity traffic on private addresses. Give each group of hosts security group rules scoped to the intended source security group or lab subnet and only the chapter's required ports. Plan administration through a restricted lab entry point or Systems Manager with its documented prerequisites. Private hosts still need an approved route to package repositories. Estimate any NAT or endpoint costs before creating those resources. [AWS VPC guide](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html) · [EC2 security group rules](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-rules-reference.html)

**Console example for your first guest.** In **VPC → Your VPCs → Create VPC**, choose **VPC and more**. Name the resources for your lab. Use a private IPv4 range that doesn't overlap a network you already use, such as 10.42.0.0/16 if that range is available. For this example choose one Availability Zone, one public subnet, zero private subnets, no NAT gateway and no VPC endpoints. Keep DNS resolution and DNS hostnames enabled. In the preview, confirm the public subnet's route table has a default IPv4 route to the internet gateway. This design is for the initial SSH guest. Follow the previous paragraph and your chapter's topology for a multi-host build.

In **EC2 → Security Groups → Create security group**, select that VPC. Under **Inbound rules**, choose **SSH** and **My IP**, then verify the displayed source is your current public IPv4 address with a /32 mask. From a VPN or a new network, the source address may change. Edit the rule to match your new address if needed. [Create a VPC](https://docs.aws.amazon.com/vpc/latest/userguide/create-vpc.html)

### 3. Launch the first instance

1. Open **EC2 → Instances → Launch instances**. Name the instance for its role and tag it with your project number so you can find it during cleanup.
2. Select the official Ubuntu Server 24.04 LTS image for Ubuntu chapters or a subscription-included RHEL 9 image for the RHEL route. Match the image and instance type to the CPU architecture required by the chapter. Check the publisher and cost shown before launch.
3. Select or create a key pair if using SSH. Save the private key securely when creating it. Keep it outside your project repository.
4. Select your lab VPC, subnet and role-specific security group. Set storage to the chapter's requirement and record which volumes are configured to delete on termination.
5. Launch, then wait for the instance status checks. Record the AMI, Region, assigned private IP, guest role and administrative connection method in your lab notes. [Launch an EC2 instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-instance-wizard.html) · [RHEL on Amazon EC2](https://aws.amazon.com/linux/commercial-linux/faqs/rhel/)

For direct SSH, open **Network settings → Edit** on the launch screen. Select the lab VPC and its public subnet, enable **Auto-assign public IP**, and select the lab security group. Under **Key pair**, create or select your key. Choose the PEM format for OpenSSH. Under **Configure storage**, check the root disk size and the delete-on-termination setting before clicking **Launch instance**. On the instance details page, confirm the instance is running, the expected security group is attached, and **Public IPv4 address** is populated. The instance's private address is for traffic within the lab.

### 4. Connect, verify and map the book's addresses

For detailed client instructions, see [Connect to AWS from your terminal or SSH client](#connect-to-aws-from-your-terminal-or-ssh-client).

Use the **Connect** tab to confirm the login name and connection method for your image. If using SSH with a downloaded key, on macOS or Linux set its mode to 600, then connect with the instance's verified address and the image user:

```bash
chmod 600 /path/to/lab-key.pem
ssh -i /path/to/lab-key.pem IMAGE_USER@INSTANCE_ADDRESS
```

Replace the sample values with your own. Confirm the host fingerprint through a trusted console or provider-supported method before accepting it. From the guest, run the readiness checks below. For multi-host work, record the private IP beside each hostname and test DNS and the required private connections from the host that will actually use them. Preserve the cloud-managed addressing unless the chapter's AWS instructions say otherwise. An EC2 security group and a guest firewall are separate controls. Check both if a documented service is unreachable. [Connect using SSH](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-linux-inst-ssh.html)

For Chapter 25, follow **Optional AWS EC2 lab setup** before the hostname and identity installation steps. Verify private addresses, forward and reverse name resolution, and synchronized clocks before running the IdM installer. Resume with the book for the deployment, policy, failover and recovery exercises.

On Windows, open PowerShell where your PEM file is stored. Run **ssh -V** to check for OpenSSH. If needed, enable the [Windows OpenSSH client](https://learn.microsoft.com/windows-server/administration/openssh/openssh_install_firstuse). Use the same SSH command shown above with a quoted Windows file path. If OpenSSH rejects the key permissions, restrict the PEM's Windows file permissions to your account before retrying. The standard Ubuntu image commonly uses **ubuntu**, and a RHEL image commonly uses **ec2-user**. Confirm the username in the Connect tab or image documentation.

For the first connection, compare the SSH fingerprint with the one in **EC2 → Instances → Actions → Monitor and troubleshoot → Get system log** if the image reports it there. Compare the fingerprint for the same key type. If it is absent, obtain it through another trusted administrative console before accepting it. If it changes later, check whether the instance was replaced before changing your known host record. [Verify the Linux instance fingerprint](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connection-prereqs-general.html)

| What you see | What to check |
| --- | --- |
| SSH times out | Check the instance status, public address, subnet route to the internet gateway, source address in the security group, and whether your network permits TCP 22. For a private instance, check the intended administration path. |
| Permission denied (publickey) | Confirm the image username, instance key pair and local PEM file. Keep the key private and retry with the correct identity. |
| Guest signs in but package updates fail | Verify DNS and egress. Check that the private subnet has the package access route you planned. For subscription-included RHEL, check the enabled repositories with **dnf repolist**. |
| The instances cannot reach a private service | Check the destination's private IP or DNS, the listening service, the allowed source and port in the destination security group, and the guest firewall. Run the chapter's connection check from the designated source instance. |

After you're connected, check repository access with **sudo apt update** on Ubuntu or **sudo dnf makecache** on RHEL. Review any errors before installing the chapter's packages.

### 5. Close the AWS lab

Run the book's cleanup first and save sanitized evidence. Then use your project tags and Region to find the disposable resources you created. Verify backups or evidence before terminating instances. Inspect EBS for retained volumes and snapshots, and check for reserved public IPs, NAT gateways or endpoints that you created for the lab. Delete or release only those lab resources when you no longer need them. Stopping an instance can leave storage and other charges in place. Recheck the inventory and billing dashboard after cleanup. [Terminate EC2 instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html)

## Connect to AWS from your terminal or SSH client

Your laptop runs the SSH client. The Linux commands you type after signing in run on the EC2 instance. This means you can use the same laptop for a single Ubuntu guest or for a larger lab with separate cloud machines. Choose local VMs when they meet the chapter's requirements. Choose cloud hosts when you need more CPU, memory, disk, or independent machines than your computer can provide.

| Your computer | Options |
| --- | --- |
| macOS | [Terminal with OpenSSH](#macos-terminal-with-openssh), [Termius](#macos-termius), or [EC2 Instance Connect](#browser-ec2-instance-connect) |
| Windows | [PuTTY](#windows-putty), [MobaXterm](#windows-mobaxterm), [OpenSSH in Ubuntu on WSL](#windows-ubuntu-on-wsl-with-openssh), Windows Terminal with OpenSSH as described above, or [EC2 Instance Connect](#browser-ec2-instance-connect) |

For direct SSH, collect the **public IPv4 address or DNS name**, the **image username**, and the **private key for the EC2 key pair selected at launch**. The usual image usernames are **ubuntu** for Ubuntu and **ec2-user** for RHEL. Check the EC2 Connect tab for the image you selected. Use TCP port 22 unless your project says otherwise. The security group must permit SSH from your current public address. Check the server fingerprint against a trusted source before accepting it in any client.

### macOS Terminal with OpenSSH

1. Open **Applications → Utilities → Terminal**. Run **ssh -V** to confirm OpenSSH is available.
2. Put the PEM key in a folder you control. In Terminal, replace the sample path, username and host with your own. Keep the quotes if the path contains spaces.

   ~~~bash
   chmod 600 "$HOME/.ssh/ltp-aws.pem"
   ssh -i "$HOME/.ssh/ltp-aws.pem" ubuntu@PUBLIC_IPV4
   ~~~

3. Verify the fingerprint when prompted. After login, run the guest checks below. Type **exit** to return to your Mac. [AWS OpenSSH connection guide](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-linux-inst-ssh.html)

### macOS Termius

1. Install Termius from its official site. In **Keychain**, import the private key for your lab. Use a local storage option if available, or choose Terminal if you prefer to keep the key out of an app's synchronization service.
2. Create a host entry. Set a recognizable label, the EC2 public address, port **22**, and the image username. Select the imported key as the SSH credential.
3. Connect, compare the host fingerprint with your trusted copy, then run the guest checks below. If authentication fails, check that the host entry uses the intended key and username. [Termius](https://termius.com/)

### Windows PuTTY

1. Install the PuTTY suite from the download link in AWS's guide. If you already have a **.ppk** for this instance, use it. If you have a **.pem**, open **PuTTYgen → Load**, select **All Files** if needed, open the PEM, and use **Save private key** to write a PPK. Changing the file extension does not convert the key.
2. Open PuTTY. In **Session**, set the public address, port **22**, and connection type **SSH**. In **Connection → Data**, set the image username, or enter it when prompted.
3. Under **Connection → SSH → Auth → Credentials**, browse for the **.ppk**. Select **Open**, confirm the server fingerprint, and run the guest checks. [AWS PuTTY and PuTTYgen instructions](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-linux-inst-from-windows.html)

### Windows MobaXterm

1. Open MobaXterm and select **Session → SSH**. In **Remote host**, enter the public address. Enable **Specify username**, enter the image user, and use port **22**.
2. Open **Advanced SSH settings**, enable **Use private key**, and select the lab PEM or PPK file. If the key is rejected, verify that the selected file is the private key paired with the instance.
3. Start the session. Verify the server fingerprint and run the guest checks. Keep connection sharing and forwarding features off unless a chapter specifically needs them. [MobaXterm documentation](https://mobaxterm.mobatek.net/documentation.html)

### Windows Ubuntu on WSL with OpenSSH

1. Open Ubuntu from the Start menu. Run **ssh -V**. If needed, install the **openssh-client** package in Ubuntu.
2. Copy the PEM from Windows into your Linux home directory with private permissions. Replace the sample Windows user, image user and address below. Keeping the working copy in the WSL home directory lets Linux enforce its file permissions.

   ~~~bash
   mkdir -p -m 700 "$HOME/.ssh"
   install -m 600 "/mnt/c/Users/WINDOWS_USER/Downloads/ltp-aws.pem" "$HOME/.ssh/ltp-aws.pem"
   ssh -i "$HOME/.ssh/ltp-aws.pem" ubuntu@PUBLIC_IPV4
   ~~~

3. Confirm the EC2 fingerprint and run the guest checks. After **exit**, you are back in your local WSL shell. [Microsoft WSL documentation](https://learn.microsoft.com/windows/wsl/)

### Browser EC2 Instance Connect

1. In the EC2 console, choose the Region, select the running guest, and open **Connect → EC2 Instance Connect**. Check that the image supports Instance Connect, the required guest software is installed, and your AWS identity has permission to connect.
2. For the console's public-IP method, the instance needs a public address and inbound SSH from the regional EC2 Instance Connect service. The direct-SSH **My IP** rule alone does not allow this browser path. Use AWS's documented regional managed prefix list where available. A private instance instead needs the configured private connection path, such as an EC2 Instance Connect Endpoint, with its own prerequisites. Avoid opening SSH to everyone.
3. Confirm the image username and choose **Connect**. A browser shell opens when the prerequisites are met. Use the guest checks below. [Instance Connect prerequisites](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-connect-prerequisites.html) · [Console connection steps](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-connect-methods.html)

### Confirm that you reached the right guest

~~~bash
hostname
whoami
cat /etc/os-release
ip -brief address
~~~

Compare the hostname, account, OS and private address with the role you wrote down before launch. For a larger lab, use distinct session labels such as ADMIN01 or WEB01 and repeat the check in each terminal before applying the chapter's commands. A successful connection to one instance does not verify the required paths between the other guests.

## macOS · Ubuntu Server in UTM

1. In **About This Mac**, identify Apple silicon or Intel. Download the Ubuntu Server 24.04 LTS ARM64 ISO for Apple silicon or AMD64 for Intel. Install UTM from its official site. [UTM documentation](https://docs.getutm.app/) · [Ubuntu Server downloads](https://ubuntu.com/download/server)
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
3. Use the default NAT network for the first guest when appropriate. For multi-host work, create or select the chapter's private lab network and attach each guest as required. Check guest names, addresses, reachability and recovery points before starting. On other Linux distributions, follow the host distribution's libvirt setup. [Ubuntu libvirt guide](https://documentation.ubuntu.com/server/how-to/virtualisation/libvirt/)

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
3. Store lab work under your Linux home directory. Where an exercise calls for systemd, check the PID 1 command below. If needed, follow Microsoft's systemd instructions, save your work in all WSL sessions, run `wsl --shutdown` in PowerShell and reopen Ubuntu.
4. For a guest reboot, independent network and storage exercises, or a chapter with several hosts, use full VMs. Reopening WSL does not demonstrate the book's VM recovery checks. [Install WSL](https://learn.microsoft.com/windows/wsl/install) · [Use systemd with WSL](https://learn.microsoft.com/windows/wsl/systemd)

On first launch, Ubuntu asks you to create a Linux username and password. To reopen it later from PowerShell, use **wsl -d Ubuntu-24.04** or replace the name with the one from **wsl --list --verbose**. To open the Linux home directory in the shell, run **cd ~** from Ubuntu. If WSL setup says virtualization is unavailable, confirm that your computer supports it and that it is enabled, then follow [Microsoft's WSL troubleshooting guide](https://learn.microsoft.com/windows/wsl/troubleshooting). For systemd, check PID 1 first. If it is not systemd, update WSL and follow the linked systemd guide to set **systemd=true** in the **[boot]** section of **/etc/wsl.conf** before restarting WSL.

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
