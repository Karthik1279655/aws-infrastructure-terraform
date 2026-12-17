# Production architecture roadmap

## Phase 2 — compute and access

Add EC2 launch configuration with encrypted EBS, IMDSv2 required, least privilege IAM and controlled ingress. Compare local container workload versus an optional small temporary EC2 lab. Do not expose SSH to the world. For SSM connectivity on private instances, assess NAT or interface endpoint cost and design.

## Phase 3 — reliable web entry

Design an ALB across both public subnets and an Auto Scaling Group across private app subnets, with security-group-to-security-group rules, health checks and rolling updates. Private egress requires an explicit solution (NAT, endpoints, or a baked AMI with suitable connectivity). The current isolated subnets do not provide internet egress. Establish a cost ceiling and calculate ALB, IPv4, EC2, EBS, data transfer and NAT charges before deploying; do not assume credits.

## Phase 4 — SRE

Add metrics, bounded-retention logs, synthetic health checks, SLOs, dashboards and failure drills (unhealthy target, application crash, scaling, AZ failure simulation). Record observed recovery; do not claim availability from architecture alone. Review CloudWatch pricing.

## Phase 5 — governance

Use separate accounts/state per environment, versioned encrypted remote state and locking, GitHub OIDC with scoped roles and manual approval for deployment, dependency lock file, pinned CI actions, security scanning, secrets management and an operational runbook. CI currently has no AWS credentials or deployment step.

Before each optional paid lab: price the exact region, choose duration, review plan, deploy only with explicit approval, destroy and verify cleanup. Billing budgets are alerts, not guaranteed spend caps.
