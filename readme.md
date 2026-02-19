
# Terraform AWS VPC Project

This repository contains Terraform code to provision a multi-environment AWS infrastructure including VPC, EC2, and S3 resources.

---

## Project Overview

**Environments:**
- `dev` — Development environment
- `prod` — Production environment

**Modules:**
- `vpc` — Creates VPC, subnets, route tables, and internet gateway
- `ec2` — Provisions EC2 instances in specified subnets
- `s3` — Creates S3 buckets with optional configuration

**State Management:**
- Local state is ignored (`.gitignore`)  
- Recommended: use **remote backend** (S3 + DynamoDB) for team collaboration and safety

---

## Folder Structure

```
.
├── environments/
│   ├── dev/
│   │   ├── terraform.tfvars
│   │   └── main.tf
│   └── prod/
│       ├── terraform.tfvars
│       └── main.tf
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── s3/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── .gitignore
├── README.md
└── terraform.tf
```
