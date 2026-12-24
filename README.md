# AWS DevOps Portfolio Project

An end-to-end DevOps project demonstrating AWS infrastructure automation, Docker containerization, and CI/CD using GitHub Actions.

## Project Overview

This project deploys a portfolio website on AWS EC2 using Docker and Amazon ECR. Infrastructure is managed through Terraform, while GitHub Actions automates application validation, Docker image publishing, and deployment.

## Architecture

```text
Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions
   |
   +---- Application CI
   |       |
   |       v
   |    Docker Build
   |
   +---- Terraform CI
   |       |
   |       v
   |    Terraform Plan
   |
   v
Amazon ECR
   |
   v
AWS Systems Manager
   |
   v
Amazon EC2
   |
   v
Docker + Nginx
   |
   v
Portfolio Website
```

## Technology Stack

- **Cloud:** AWS
- **Infrastructure as Code:** Terraform
- **CI/CD:** GitHub Actions
- **Containerization:** Docker
- **Container Registry:** Amazon ECR
- **Compute:** Amazon EC2 (Ubuntu 24.04)
- **Deployment:** AWS Systems Manager (SSM)
- **Authentication:** GitHub OIDC
- **Web Server:** Nginx
- **Version Control:** Git and GitHub

## Repository Structure

```text
aws-terraform-ec2-project/
│
├── .github/
│   └── workflows/
│       ├── app-ci.yml
│       ├── docker-ecr.yml
│       ├── ec2-deploy.yml
│       ├── terraform-ci.yml
│       └── terraform-deploy.yml
│
├── portfolio-app/
│   ├── index.html
│   ├── css/
│   ├── js/
│   ├── Dockerfile
│   └── favicon.svg
│
├── scripts/
│   ├── ec2-bootstrap.sh
│   └── setup.sh
│
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── security_group.tf
├── iam.tf
├── .gitignore
└── README.md
```

## CI/CD Workflows

| Workflow | Responsibility |
|---|---|
| Application CI | Validates application files and Docker build on PR |
| Docker ECR | Builds and pushes Docker images to ECR |
| EC2 Deploy | Manually deploys the application through SSM |
| Terraform CI | Runs formatting, validation and Terraform plan |
| Terraform Deploy | Manually executes infrastructure deployment with approval |

Application and infrastructure pipelines are separated to avoid unnecessary workflow execution.

## AWS Infrastructure

Terraform provisions:

- VPC and public subnet
- Internet Gateway and route table
- Security Group
- Ubuntu EC2 instance
- EC2 IAM role and instance profile
- Systems Manager and ECR access permissions

Terraform state is stored remotely in Amazon S3 with encryption and state locking.

## Deployment Process

1. Developer pushes application changes to GitHub.
2. Pull Request triggers Application CI.
3. Terraform changes trigger the separate Terraform CI.
4. After merging application changes into `main`, GitHub Actions builds the Docker image.
5. Docker image is pushed to Amazon ECR with a commit SHA tag.
6. EC2 deployment is triggered manually.
7. GitHub Actions starts EC2 and waits for SSM connectivity.
8. The image is pulled from ECR and deployed through SSM.
9. Candidate and production health checks verify the deployment.
10. Rollback logic restores the previous application if deployment fails.

## Security and Reliability

- GitHub OIDC authentication instead of static AWS access keys.
- IAM roles for least-privilege access.
- EC2 access through AWS Systems Manager.
- Encrypted Terraform remote state.
- Docker image deployment using SHA-256 digest.
- Candidate health checks before production replacement.
- Rollback mechanism for failed deployments.
- EC2 IMDSv2 enforcement.

## Current Project Status

**Completed and verified:**
- Terraform infrastructure deployment.
- GitHub Actions Application CI.
- GitHub Actions Terraform CI.
- Docker image build and ECR push.
- Automated EC2 deployment through SSM.
- Application health checks and rollback.
- Portfolio website accessibility.

**Planned enhancement:**
- Lower environment (DEV) automatic deployment.
- Production promotion using the same tested image digest.
- Production approval through GitHub Environments.
- Cleaner environment-based deployment structure.

The lower-to-production promotion workflow
