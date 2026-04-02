# Terraform AWS Infrastructure Lab

A production-style AWS environment deployed entirely through Terraform IaC.
Includes VPC, public/private subnets, security groups, EC2, and a GitHub Actions CI pipeline that runs `terraform plan` on every push.

## Architecture

```
                    Internet
                       |
               Internet Gateway
                       |
              ┌────────────────┐
              │   Public Subnet │  10.0.1.0/24
              │   (10.0.1.0/24) │
              │                │
              │  ┌──────────┐  │
              │  │  EC2     │  │  t2.micro - Amazon Linux 2023
              │  │  Web     │  │  Apache HTTP Server
              │  └──────────┘  │
              └────────────────┘
                       |
              ┌────────────────┐
              │  Private Subnet │  10.0.2.0/24
              │  (10.0.2.0/24) │  No direct internet access
              └────────────────┘
```

## What Was Built

- **VPC** — Custom VPC with DNS hostnames enabled
- **Subnets** — Public subnet (internet-facing) + Private subnet (isolated)
- **Internet Gateway** — Attached to VPC with route table for public subnet
- **Security Groups** — Web SG (HTTP/HTTPS/SSH) + Private SG (internal only)
- **EC2 Instance** — t2.micro with Apache, deployed via user_data script
- **Remote State** — Terraform state stored in S3 (not local)
- **GitHub Actions** — CI pipeline runs fmt, validate, plan on every push

## Module Structure

```
terraform-aws-lab/
├── main.tf                    # Root module - wires everything together
├── variables.tf               # Input variables
├── outputs.tf                 # Output values
├── terraform.tfvars           # Variable values
├── modules/
│   ├── vpc/                   # VPC, subnets, IGW, route tables
│   ├── ec2/                   # EC2 instance with user_data
│   └── security-groups/       # Web SG + Private SG
└── .github/
    └── workflows/
        └── terraform.yml      # CI pipeline
```

## Usage

### Prerequisites
- Terraform >= 1.0
- AWS CLI configured

### Deploy

```bash
terraform init
terraform plan
terraform apply
```

### Destroy (important — avoid AWS charges)

```bash
terraform destroy
```

## GitHub Actions CI

Every push triggers:
1. `terraform fmt -check` — enforces formatting standards
2. `terraform validate` — checks configuration is valid
3. `terraform plan` — shows what would change

Add these secrets to your GitHub repo:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

## Screenshots

| Step | Screenshot |
|------|-----------|
| terraform init | ![init](screenshots/terraform-init.png) |
| terraform plan | ![plan](screenshots/terraform-plan.png) |
| terraform apply | ![apply](screenshots/terraform-apply.png) |
| AWS Console - VPC | ![vpc](screenshots/aws-vpc.png) |
| GitHub Actions - CI passing | ![ci](screenshots/github-actions.png) |

## Skills Demonstrated

`Terraform` `Infrastructure as Code` `AWS VPC` `AWS EC2` `AWS IAM`
`Security Groups` `GitHub Actions` `CI/CD` `Remote State` `Terraform Modules`
`Cloud Architecture` `Network Segmentation`
