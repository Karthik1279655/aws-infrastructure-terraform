# Day 1 — Networking foundation (120 minutes)

## 30 min: Understand the architecture

- VPC: logical isolated IP network. CIDR /16 gives 65,536 IPv4 addresses before any reservations.
- Subnet: AZ-scoped range. Each /24 has 256 addresses; AWS reserves five.
- Public subnet: route to Internet Gateway. Workloads also need a public IP and permitted traffic.
- Isolated subnet: only VPC-local routing here; no NAT or public default route.
- Route tables determine forwarding; security groups and network ACLs handle traffic filtering.
- Terraform root module calls a reusable child module. for_each gives stable keys by AZ.

## 45 min: Build and test without AWS

Run the five commands from README. Read versions.tf, variables.tf and modules/network/main.tf. Draw the two AZs, four CIDRs and route associations yourself. Note how cidrsubnet derives /24 networks.

## 30 min: Break, debug, fix

1. Make map_public_ip_on_launch true on the public subnets. Run terraform test. Identify the failing assertion. Revert and rerun.
2. Temporarily change the public route destination to 10.99.0.0/16. Run terraform test; observe the route assertion fail. Revert.
3. Check the isolated route table manually: no aws_route or inline route directs its default traffic to an IGW or NAT. Try explaining what would happen if this changed. The mocked tests do not exhaustively inspect AWS routes.
4. Change vpc_cidr default to 10.43.0.0/16 and observe the expected-CIDR test fail. Restore it.

Do not apply these intentionally broken configurations.

## 15 min: Interview review

- **Why two AZs?** Prepare the network for redundancy; application availability still needs healthy replicated workloads.
- **Public vs private vs isolated?** Public has IGW route; private can use NAT or other egress; isolated lacks a default external route.
- **Why disable automatic public IP assignment?** Avoid accidental exposure and address cost; explicitly design any required public edge.
- **Plan vs apply?** Plan describes proposed changes; apply executes approved changes.
- **Why mock tests?** Test module logic without AWS calls, but still need integration tests for real connectivity.
- **Why state?** Terraform associates configuration addresses with real resources; state requires secure storage and access controls.

## Evidence to capture

Record your own terraform version, test output, deliberate failure output, recovery results and one architecture diagram in a lab journal. Never capture credentials or private state. No cloud deployment is necessary for this milestone.
