# AWS Infrastructure Automation using Terraform & GitHub Actions

## Project Overview

This project demonstrates how to provision AWS infrastructure using Terraform and automate infrastructure workflows using GitHub Actions.

It follows Infrastructure as Code (IaC) principles and uses GitHub OIDC for secure authentication between GitHub Actions and AWS.

## Tech Stack

- AWS
- Terraform
- Git & GitHub
- GitHub Actions
- AWS IAM
- Amazon S3
- GitHub OIDC
- Linux

## Architecture

```text
Developer
    |
GitHub Repository
    |
Pull Request
    |
GitHub Actions
    |
Terraform Format & Validate
    |
AWS Authentication (OIDC)
    |
Terraform Plan
    |
Manual Approval
    |
Terraform Apply
    |
AWS Infrastructure
```

## Infrastructure Components

The project is designed to provision:

- VPC and Public Subnet
- Internet Gateway and Route Table
- Security Groups
- EC2 Instance
- NGINX Web Server

## Project Structure

```text
terraform-aws-project/
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── .gitignore
└── README.md
```

## Key Implementations

- Provision AWS infrastructure using Terraform.
- Manage remote Terraform state using Amazon S3.
- Enable S3 versioning and encryption.
- Configure IAM roles and least-privilege access.
- Authenticate GitHub Actions with AWS using OIDC.
- Automate Terraform formatting, validation and planning.
- Implement pull request and branch protection workflows.
- Plan manual approval before infrastructure deployment.

## Setup

Prerequisites:
- AWS Account
- GitHub Account
- Terraform CLI
- AWS CLI
- Git

Clone the repository:

```bash
git clone <YOUR_REPOSITORY_URL>
cd <YOUR_PROJECT_DIRECTORY>
```

Initialize and validate Terraform:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Review the execution plan before applying any infrastructure changes.

## Project Status

- [x] Terraform infrastructure configuration
- [x] S3 remote backend setup
- [x] IAM and GitHub OIDC configuration
- [x] GitHub Actions CI pipeline
- [x] Terraform Plan automation
- [x] Branch protection and PR workflow
- [ ] GitHub Environment approval
- [ ] Terraform Apply automation
- [ ] Infrastructure deployment and verification

## Security Practices

- Use IAM roles instead of static AWS access keys.
- Use OIDC for GitHub Actions authentication.
- Restrict SSH access.
- Enable S3 encryption and versioning.
- Protect the main branch.
- Review Terraform plans before deployment.
- Never commit secrets or state files to GitHub.

## Learning Outcomes

Hands-on experience with AWS networking, Terraform, remote state management, IAM, OIDC authentication, CI/CD automation and infrastructure deployment workflows.

## Author

**DevOps Learning Project**

AWS | Terraform | GitHub Actions | CI/CD | Infrastructure as Code
