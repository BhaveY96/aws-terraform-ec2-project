# AWS Infrastructure Provisioning Using Terraform

![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04-E95420?logo=ubuntu)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Project Overview

This project demonstrates automated AWS infrastructure provisioning using Terraform (Infrastructure as Code).

It provisions a VPC, public subnet, Internet Gateway, route table, security group, and EC2 instance. NGINX is installed automatically using EC2 User Data.

## Architecture

**AWS Region:** Mumbai (`ap-south-1`)

- VPC: `10.0.0.0/16`
- Public Subnet: `10.0.1.0/24`
- EC2: Ubuntu 24.04 (`t3.micro`)
- Web Server: NGINX
- HTTP: Port 80
- SSH: Port 22 (restricted to my IP)

## Technologies Used

- AWS (VPC, EC2, IAM, S3)
- Terraform
- Ubuntu Linux
- NGINX
- Git & GitHub

## Project Structure

```text
.
├── backend.tf
├── provider.tf
├── variables.tf
├── main.tf
├── security_group.tf
├── outputs.tf
├── .gitignore
└── .terraform.lock.hcl
```

## Key Implementations

- Automated AWS infrastructure provisioning using Terraform.
- Configured VPC networking and public internet access.
- Deployed EC2 with automated NGINX installation.
- Implemented security groups with restricted SSH access.
- Configured S3 remote state with versioning and native state locking.
- Managed infrastructure lifecycle using Terraform.

## Deployment

Clone the repository:

```bash
git clone https://github.com/BhaveY96/aws-terraform-ec2-project.git
cd aws-terraform-ec2-project
```

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform fmt -recursive
terraform validate
```

Review and deploy:

```bash
terraform plan
terraform apply
```

Destroy infrastructure after completing the lab:

```bash
terraform destroy
```

## Key Learnings

- Hands-on experience with AWS networking and EC2.
- Practical implementation of Terraform resources, variables and outputs.
- Terraform state management using Amazon S3.
- IAM roles and permission management.
- Infrastructure deployment, validation and cleanup.

## Future Enhancements

- Create reusable Terraform modules.
- Implement Dev, UAT and Production environments.
- Integrate GitHub Actions for CI/CD.
- Automate Terraform validation and deployment workflows.

## Author

**BhaveY96**

[GitHub Profile](https://github.com/BhaveY96)

[Project Repository](https://github.com/BhaveY96/aws-terraform-ec2-project)
