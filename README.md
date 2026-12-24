# AWS DevOps & Kubernetes Portfolio Project

An end-to-end DevOps portfolio project demonstrating **Infrastructure as Code, AWS automation, CI/CD, Docker containerization, Kubernetes orchestration, and application deployment**.

This repository showcases practical DevOps implementation using AWS, Terraform, GitHub Actions, Docker, Amazon ECR, Kubernetes, and Traefik.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [AWS Infrastructure with Terraform](#aws-infrastructure-with-terraform)
- [CI/CD with GitHub Actions](#cicd-with-github-actions)
- [Docker Containerization](#docker-containerization)
- [Kubernetes Deployment](#kubernetes-deployment)
- [Traefik Ingress Configuration](#traefik-ingress-configuration)
- [Deployment and Verification](#deployment-and-verification)
- [Security and Reliability](#security-and-reliability)
- [Troubleshooting](#troubleshooting)
- [Learning Outcomes](#learning-outcomes)
- [Future Enhancements](#future-enhancements)

---

## Project Overview

The objective of this project is to build and deploy a portfolio application using modern DevOps tools and industry practices.

The project contains two deployment tracks:

**1. AWS deployment**

- Provision AWS infrastructure using Terraform.
- Build and containerize the application using Docker.
- Push container images to Amazon ECR.
- Automate CI/CD using GitHub Actions.
- Deploy the application on Amazon EC2 using AWS Systems Manager.
- Use GitHub OIDC for AWS authentication.

**2. Local Kubernetes deployment**

- Deploy the containerized portfolio application on Kubernetes.
- Run multiple application replicas.
- Expose the application internally using a ClusterIP Service.
- Configure Traefik as the Ingress Controller.
- Route HTTP traffic using hostname-based Ingress rules.
- Validate application health using Kubernetes probes.

The Kubernetes implementation currently uses Docker Desktop Kubernetes for local learning and testing. It is separate from the AWS EC2 deployment.

---

## Architecture

### AWS Deployment Architecture

```text
              Developer
                  |
                  v
           GitHub Repository
                  |
                  v
           GitHub Actions
                  |
          +-------+-------+
          |               |
          v               v
     Application CI   Terraform CI
          |               |
          v               v
     Docker Build    Terraform Plan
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

### Kubernetes Deployment Architecture

```text
                  User
                   |
                   v
          portfolio.local:8083
                   |
                   v
             Traefik Ingress
                   |
                   v
          portfolio-ingress
                   |
                   v
          portfolio-service
             ClusterIP
                   |
           +-------+-------+
           |               |
           v               v
       Pod Replica 1   Pod Replica 2
           |               |
           +-------+-------+
                   |
                   v
            Nginx Container
                   |
                   v
            Portfolio Website
```

---

## Technology Stack

| Category | Technology |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Compute | Amazon EC2 |
| Remote Deployment | AWS Systems Manager |
| Authentication | GitHub OIDC |
| Container Orchestration | Kubernetes |
| Local Kubernetes Environment | Docker Desktop |
| Package Management | Helm |
| Ingress Controller | Traefik |
| Web Server | Nginx |
| Version Control | Git and GitHub |
| Operating System | Ubuntu / Linux |

---

## Project Structure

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
│   │   └── style.css
│   ├── js/
│   │   └── script.js
│   ├── Dockerfile
│   └── favicon.svg
│
├── kubernetes/
│   ├── base/
│   │   ├── deployment.yaml
│   │   ├── service.yaml
│   │   └── ingress.yaml
│   │
│   └── traefik/
│       └── values.yaml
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

---

## AWS Infrastructure with Terraform

Terraform is used to provision and manage AWS infrastructure through Infrastructure as Code.

### AWS Resources

The Terraform configuration provisions:

- Amazon VPC.
- Public subnet.
- Internet Gateway.
- Route table and association.
- Security Group.
- Ubuntu EC2 instance.
- EC2 IAM role and instance profile.
- Permissions for Systems Manager and Amazon ECR.

### Terraform Remote State

Terraform state is stored remotely in Amazon S3 with encryption and state locking.

### Terraform Workflow

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

Review the execution plan before applying infrastructure changes.

---

## CI/CD with GitHub Actions

GitHub Actions automates application validation, Docker image publishing, and infrastructure workflows.

### Workflows

| Workflow | Responsibility |
|---|---|
| Application CI | Validates application files and Docker build |
| Docker ECR | Builds and pushes images to Amazon ECR |
| EC2 Deploy | Deploys the application through AWS SSM |
| Terraform CI | Runs formatting, validation, and Terraform plan |
| Terraform Deploy | Executes infrastructure deployment with approval |

Application and infrastructure pipelines are separated to avoid unnecessary workflow execution.

### Application Deployment Flow

1. Developer pushes application changes to GitHub.
2. Pull Request triggers Application CI.
3. Application changes are merged into `main`.
4. GitHub Actions builds the Docker image.
5. The image is pushed to Amazon ECR using a commit SHA tag.
6. EC2 deployment is triggered manually.
7. GitHub Actions starts EC2 and waits for SSM connectivity.
8. The application image is pulled from ECR.
9. Deployment and health checks are performed.
10. Rollback logic restores the previous application if deployment fails.

---

## Docker Containerization

The portfolio application is containerized using Docker and served through Nginx.

The Dockerfile uses a multi-stage build approach.

### Build Docker Image

```bash
cd portfolio-app

docker build -t yash-portfolio:v3 .
```

### Run Container

```bash
docker run -d \
  --name yash-portfolio \
  -p 8080:80 \
  yash-portfolio:v3
```

### Verify Container

```bash
docker ps
```

Open:

```text
http://localhost:8080
```

---

## Kubernetes Deployment

The portfolio application is deployed on a local Kubernetes cluster using Docker Desktop.

### Kubernetes Resources

| Resource | Name | Purpose |
|---|---|---|
| Namespace | portfolio-dev | Isolates development resources |
| Deployment | portfolio | Manages application replicas |
| Pods | 2 replicas | Runs application containers |
| Service | portfolio-service | Provides internal application access |
| Ingress | portfolio-ingress | Routes incoming HTTP traffic |

### 1. Verify Kubernetes Context

```bash
kubectl config current-context
kubectl get nodes
```

### 2. Create Namespace

```bash
kubectl create namespace portfolio-dev
```

### 3. Deploy Application

```bash
kubectl apply -f kubernetes/base/deployment.yaml
```

### 4. Create Service

```bash
kubectl apply -f kubernetes/base/service.yaml
```

### 5. Verify Deployment

```bash
kubectl get deployments -n portfolio-dev

kubectl get pods -n portfolio-dev

kubectl get services -n portfolio-dev
```

### 6. Verify Application Replicas

```bash
kubectl get pods -o wide -n portfolio-dev
```

The Deployment is configured with two replicas.

### 7. Verify Service Endpoints

```bash
kubectl get endpoints -n portfolio-dev
```

The Service routes traffic to the available application Pods.

---

## Traefik Ingress Configuration

Traefik is deployed using Helm and acts as the Kubernetes Ingress Controller.

### Traefik Configuration

- Helm-based installation.
- Dedicated `traefik` namespace.
- Kubernetes Ingress provider enabled.
- Ingress class configured as `traefik`.
- Application namespace restricted to `portfolio-dev`.
- ClusterIP Service for local access.

### Install Traefik

After adding the official Helm repository:

```bash
helm repo add traefik https://traefik.github.io/charts

helm repo update
```

Install using the project configuration:

```bash
helm install traefik traefik/traefik \
  --namespace traefik \
  --create-namespace \
  --values kubernetes/traefik/values.yaml \
  --wait
```

### Apply Ingress

```bash
kubectl apply -f kubernetes/base/ingress.yaml
```

### Verify Ingress

```bash
kubectl get ingress -n portfolio-dev

kubectl get ingressclass
```

### Access the Application Locally

Add this entry to the Windows hosts file:

```text
127.0.0.1 portfolio.local
```

Start Traefik port forwarding:

```bash
kubectl port-forward -n traefik service/traefik 8083:80
```

Open the application:

```text
http://portfolio.local:8083
```

The request is routed through Traefik to the Kubernetes Service and then to one of the available application Pods.

---

## Deployment and Verification

### Kubernetes Health Checks

The Deployment includes:

- Readiness Probe to determine whether a Pod can receive traffic.
- Liveness Probe to detect an unhealthy container.
- CPU and memory requests.
- CPU and memory limits.

### Useful Commands

```bash
# Cluster information
kubectl cluster-info

# List nodes
kubectl get nodes

# List namespaces
kubectl get namespaces

# List application resources
kubectl get all -n portfolio-dev

# Describe deployment
kubectl describe deployment portfolio -n portfolio-dev

# View application logs
kubectl logs deployment/portfolio -n portfolio-dev

# Describe a Pod
kubectl describe pod <pod-name> -n portfolio-dev

# Check Ingress
kubectl describe ingress portfolio-ingress -n portfolio-dev

# Check Traefik
kubectl get pods -n traefik
```

---

## Security and Reliability

The project demonstrates the following security and reliability practices:

- GitHub OIDC authentication instead of static AWS access keys.
- IAM roles and permissions for AWS services.
- EC2 access through AWS Systems Manager
