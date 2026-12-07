# Project Zero · Set up your Linux lab

Use this setup guide with Chapters 1 and 2 of *Linux Through Projects*. Choose one route to start. Open the chapter for the project you plan to build and check its host count, operating system, network and storage requirements before creating machines. When your lab passes the readiness checks below, continue with the book's project walkthrough.

| Your computer or lab | Choose this route | When to choose a different route |
| --- | --- | --- |
| Windows with WSL 2 | [Ubuntu on WSL](#windows--ubuntu-on-wsl-2) for compatible shell, Bash, package and file exercises | Use independent VMs for exercises that require a real guest reboot, separate consoles, snapshots, disks, multiple network segments or independent client checks. |
| macOS | [Ubuntu Server in UTM](#macos--ubuntu-server-in-utm) | Use a compatible cloud image if the project requires a distribution or CPU architecture you cannot virtualize locally. |
| Linux desktop | [Ubuntu Server with KVM and virt-manager](#linux--ubuntu-server-with-kvm-and-virt-manager) | Use separate lab guests for system changes and failure exercises. |
| Any computer with AWS access | [Linux on Amazon EC2](#aws--linux-on-amazon-ec2) | Use local VMs if the exercise needs hypervisor console or adapter behavior specific to the book's local lab. |

## AWS · Linux on Amazon EC2

### 1. Plan the lab and its cost

Pick one AWS Region. List each host role, the image and CPU architecture it requires, and which hosts must be available at the same time. Use the chapter and Appendix B to size the guests and disks. For Chapter 25, use the chapter's RHEL 9 route and keep the prescribed IdM names, domain, and realm.

Use a dedicated lab account or an appropriately scoped identity in an account you control. Enable MFA, keep the root account for account administration, and avoid using production credentials or data in the lab. Estimate EC2, RHEL licensing, EBS, snapshots, IPv4 and data transfer before launching. Set an AWS Budget with alerts. Budget alerts can arrive after usage has accrued and should not be treated as a hard spending cap. [AWS Pricing Calculator](https://calculator.aws/) · [AWS Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html)

### 2. Create the lab network

In the VPC console, create a dedicated VPC and subnet for the lab. Choose a CIDR that does not overlap your home network or other connected networks. Record your private address ranges. For a first single-host exercise using direct SSH, use a subnet with a route to an internet gateway and assign a public IPv4 address only to the host you need to reach. In EC2, create a lab security group with inbound TCP 22 restricted to your current public IP. Leave other inbound ports closed until a specific chapter requires a private flow.

For a multi-host exercise, keep the application, database and identity traffic on private addresses. Give each group of hosts security group rules scoped to the intended source security group or lab subnet and only the chapter's required ports. Plan administration through a restricted lab entry point or Systems Manager with its documented prerequisites. Private hosts still need an approved route to package repositories. Estimate any NAT or endpoint costs before creating those resources. [AWS VPC guide](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html) · [EC2 security group rules](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-rules-reference.html)

### 3. Launch the first instance

1. Open **EC2 → Instances → Launch instances**. Name the instance for its role and tag it with your project number so you can find it during cleanup.
2. Select the official Ubuntu Server 24.04 LTS image for Ubuntu chapters or a subscription-included RHEL 9 image for the RHEL route. Match the image and instance type to the CPU architecture required by the chapter. Check the publisher and cost shown before launch.
3. Select or create a key pair if using SSH. Save the private key securely when creating it. Keep it outside your project repository.
4. Select your lab VPC, subnet and role-specific security group. Set storage to the chapter's requirement and record which volumes are configured to delete on termination.
5. Launch, then wait for the instance status checks. Record the AMI, Region, assigned private IP, guest role and administrative connection method in your lab notes. [Launch an EC2 instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-instance-wizard.html) · [RHEL on Amazon EC2](https://aws.amazon.com/linux/commercial-linux/faqs/rhel/)

### 4. Connect, verify and map the book's addresses

Use the **Connect** tab to confirm the login name and connection method for your image. If using SSH with a downloaded key, on macOS or Linux set its mode to 600, then connect with the instance's verified address and the image user:

```bash
chmod 600 /path/to/lab-key.pem
ssh -i /path/to/lab-key.pem IMAGE_USER@INSTANCE_ADDRESS
```

Replace the sample values with your own. Confirm the host fingerprint through a trusted console or provider-supported method before accepting it. From the guest, run the readiness checks below. For multi-host work, record the private IP beside each hostname and test DNS and the required private connections from the host that will actually use them. Preserve the cloud-managed addressing unless the chapter's AWS instructions say otherwise. An EC2 security group and a guest firewall are separate controls. Check both if a documented service is unreachable. [Connect using SSH](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-linux-inst-ssh.html)

For Chapter 25, follow **Optional AWS EC2 lab setup** before the hostname and identity installation steps. Verify private addresses, forward and reverse name resolution, and synchronized clocks before running the IdM installer. Resume with the book for the deployment, policy, failover and recovery exercises.

### 5. Close the AWS lab

Run the book's cleanup first and save sanitized evidence. Then use your project tags and Region to find the disposable resources you created. Verify backups or evidence before terminating instances. Inspect EBS for retained volumes and snapshots, and check for reserved public IPs, NAT gateways or endpoints that you created for the lab. Delete or release only those lab resources when you no longer need them. Stopping an instance can leave storage and other charges in place. Recheck the inventory and billing dashboard after cleanup. [Terminate EC2 instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html)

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
