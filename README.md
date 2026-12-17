# AWS Infrastructure with Terraform

Production-oriented AWS learning lab by E M Karthik. Build, break, diagnose, fix, and repeat.

**Status:** Phase 1 — VPC foundation; AWS deployment not performed. No paid resources are provisioned by CI.

## Architecture (Phase 1)

```mermaid
flowchart TB
    IGW[Internet gateway] --> RT[Public route table]
    subgraph VPC["VPC 10.42.0.0/16"]
        RT --> PA["Public subnet A: 10.42.0.0/24"]
        RT --> PB["Public subnet B: 10.42.1.0/24"]
        PR[Isolated route table - local route only] --> IA["Isolated subnet A: 10.42.10.0/24"]
        PR --> IB["Isolated subnet B: 10.42.11.0/24"]
    end
```

The Internet Gateway and route table provide a potential internet path for the public subnets; no public IP addresses or workloads are created. The isolated subnets have no default internet route. VPC-local traffic remains possible; subnet isolation is not a substitute for security groups.

## Lab 01 — VPC and subnets (2 hours)

Prerequisites: Terraform >= 1.7, Git, internet for the provider download. You do not need credentials or an AWS account for the mocked tests.

```bash
git clone https://github.com/Karthik1279655/aws-infrastructure-terraform.git
cd aws-infrastructure-terraform
terraform init -backend=false
terraform fmt -recursive
terraform validate
terraform test
```

Tests mock AWS and only plan. They assert the two-AZ topology, expected CIDRs, no automatic public IPs, DNS support and route table associations. A mock test does not prove live AWS connectivity or permissions.

See [Lab guide](docs/lab-01.md) for the learning exercises and interview questions, and [architecture roadmap](docs/roadmap.md) for paid-resource decision gates.

### Optional real networking-only deployment

Only use a dedicated sandbox AWS account and short-lived credentials, after reviewing AWS pricing and account budgets. Never use work credentials, never apply on production. The baseline config creates no EC2, load balancers, NAT gateways, Elastic IPs, interface endpoints or databases. AWS charges can still arise from account features or future modifications; review the plan.

```bash
aws sts get-caller-identity
terraform init
terraform plan -out=lab.tfplan
terraform show lab.tfplan
# ONLY after reviewing the plan and confirming the intended account:
terraform apply lab.tfplan
terraform output
# When done:
terraform plan -destroy -out=destroy.tfplan
terraform show destroy.tfplan
terraform apply destroy.tfplan
terraform state list
```

Never commit state, plan files, credentials, or private variables. Destroy only this isolated lab state. Verify the AWS console has no remaining lab resources.

## Project progression

| Stage | Output | Status |
|---|---|---|
| 1 | VPC, subnets, routes and mocked tests | Source available; run tests |
| 2 | EC2, IAM/SSM and secured web workload | Planned |
| 3 | ALB, target health and Auto Scaling | Planned |
| 4 | CloudWatch, SLOs and failure drills | Planned |
| 5 | Remote state, CI security and deployment governance | Planned |

## References

- [Terraform provider mocking](https://developer.hashicorp.com/terraform/language/tests/mocking)
- [AWS VPC documentation](https://docs.aws.amazon.com/vpc/latest/userguide/)
- [AWS VPC pricing](https://aws.amazon.com/vpc/pricing/)
