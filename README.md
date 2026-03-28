# Terraform AWS EC2 Nginx

Lab project to privision a simple infrastructure on AWS using Terraform.

## Resources created
- VPC
- Public subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 with Nginx

## Purpose
Practice:
- Terraform
- AWS
- Infrastructure as code
- Provisioning a Linux Instance with user_data

## How to run
```bash
terraform init
terraform fmt
terraform validate
terraform plan -out plan.out
terraform apply "plan.out"
