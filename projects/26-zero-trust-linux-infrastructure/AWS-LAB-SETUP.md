# Run Project 26 on Amazon EC2

Use this setup with Chapter 28 of *Linux Through Projects* if you want to run the entire seven-host lab in AWS. Start here before the chapter’s environment setup. Once the hosts and private routes are ready, return to the chapter for the security configuration, verification, recovery exercises, and cleanup.

## 1. Plan your lab

- Open the [Amazon EC2 console](https://console.aws.amazon.com/ec2/). Choose one AWS Region and one Availability Zone for all resources below.
- Use seven Ubuntu Server 24.04 LTS EC2 instances. Check your regional On-Demand vCPU quota before launching. For GATEWAY01, choose an instance type with at least four supported network interfaces. [EC2 interface limits by instance type](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AvailableIpPerENI.html)
- Estimate the cost of the instances, EBS storage, any public IPv4 addresses, and any NAT gateways or VPC endpoints you choose for bootstrap access. Tag lab resources `Project=ltp-26` so you can find them at cleanup. [AWS Pricing Calculator](https://calculator.aws/)
- Arrange independent administrative access before changing SSH or UFW. If using EC2 Serial Console, verify that it is enabled for your account and that you can log in to the guest. Test access on each VM before relying on it for recovery. [EC2 Serial Console prerequisites](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-serial-console-prerequisites.html)

## 2. Create the networks and hosts

In the [VPC console](https://console.aws.amazon.com/vpc/), create four VPCs, each with the single subnet below. Use the same CIDR for its VPC and subnet. Separate VPCs keep AWS’s automatic local routes from connecting the four lab zones directly. Place all four subnets in the same Availability Zone.

| Zone | VPC and subnet CIDR | GATEWAY01 interface | Other Ubuntu hosts |
| --- | --- | --- | --- |
| Admin | `192.168.10.0/24` | `192.168.10.4` | ADMIN01 `192.168.10.10` |
| Management | `10.10.10.0/24` | `10.10.10.4` | IDM01 `10.10.10.10`, LOG01 `10.10.10.20` |
| Application | `10.20.20.0/24` | `10.20.20.4` | APP01 `10.20.20.11`, APP02 `10.20.20.12` |
| Database | `10.30.30.0/24` | `10.30.30.4` | DB01 `10.30.30.11` |

1. In **EC2 → Instances → Launch instances**, launch GATEWAY01 in the admin subnet and set its primary private IPv4 address to `192.168.10.4`.
2. In **EC2 → Network Interfaces**, create an interface in each of the other three VPCs using the gateway address above. Attach all three to GATEWAY01. In Ubuntu, use `ip -br address` and match the interfaces to the addresses in the table. If a secondary interface has no address, match it by MAC address in the console and configure its AWS-assigned private address and prefix in the guest. Keep one default route. [Attach interfaces across VPCs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/scenarios-enis.html)
3. Launch the other six hosts in their listed subnets using the private IPs above. Keep management, application and database services private. Plan outbound package access before setup. One option is a temporary NAT gateway in an additional public subnet of each VPC needing internet access. Allow only the outbound access needed for package installation, then remove the temporary default routes and NAT resources once provisioning is complete. [Configure public NAT for private subnets](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-scenarios.html)
4. Write down the four AWS network interface IDs and the four actual Linux interface names for GATEWAY01. Use those Linux names wherever the chapter asks for a gateway interface. AWS reserves each subnet’s `.1` address for its VPC router. Use the `.4` addresses above for GATEWAY01 wherever the chapter refers to its physical `.1` addresses, including the WireGuard endpoint `192.168.10.4:51820`. Keep the separate WireGuard overlay addresses from the book. [AWS subnet address reservations](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html)

## 3. Route between the four zones

1. Turn off **source/destination checking** on GATEWAY01 and its attached network interfaces so the gateway can forward packets for other hosts. [EC2 source/destination checks](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html)
2. In **VPC → Route tables**, associate a route table with each lab subnet. Leave its own CIDR’s local route in place. Add a route for each of the other three lab CIDRs. For all three routes in a given table, select **Network Interface** and target the GATEWAY01 interface in the **source subnet’s** VPC. Apply this in all four zones so return packets also traverse GATEWAY01. Keep the other guests’ AWS-provided default routes during setup. Use these VPC routes for the chapter’s inter-zone routing prerequisites. [VPC routing through an appliance](https://docs.aws.amazon.com/vpc/latest/userguide/route-table-options.html)
3. In each zone’s security groups, scope inbound traffic to the private source IPs or lab CIDRs needed for the chapter. Permit the chapter’s WireGuard UDP 51820 from ADMIN01 to GATEWAY01 and its intended SSH path. Permit PostgreSQL TCP 5432 from APP01 and APP02 and rsyslog TCP 514 from APP01, APP02 and DB01 where the chapter calls for those paths. When traffic traverses a routing appliance, use the originating private IP or CIDR in the security group rules. Keep the chapter’s Linux UFW and host rules in place. During a denial exercise, follow the chapter to determine which layer should deny the request. A timeout by itself does not show that UFW made the decision.
4. Before moving on, confirm that each host has the private address in the table. From ADMIN01, verify the WireGuard handshake at the chapter checkpoint. When you reach the service checks, confirm the expected allowed paths and verify that GATEWAY01 sees the routed traffic before interpreting any denied results. On APP01, confirm that `cat /sys/module/apparmor/parameters/enabled` returns `Y` before the AppArmor exercise.

## 4. Finish the chapter and remove AWS resources

Complete the chapter’s cleanup and keep only sanitized evidence. Terminate all seven EC2 instances, then check for leftover EBS volumes, secondary network interfaces, Elastic IPs, NAT gateways, and VPC endpoints created for this lab. Remove the remaining lab routes, gateways, security groups, subnets, and VPCs. Use your lab tag and the Region you selected to confirm that the resources are gone.
