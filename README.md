# CloudSphere Enterprise ☁️

### Enterprise Cloud & DevOps Engineering Platform

A hands-on AWS and DevOps engineering project demonstrating Infrastructure as Code, configuration management, containerization, and CI/CD automation.

**Live Website:** http://13.232.190.112

**GitHub Repository:** https://github.com/kartik200520/CloudSphere-Enterprise

---

## 📌 Project Overview

CloudSphere Enterprise is a practical Cloud and DevOps project built to automate cloud infrastructure provisioning, server configuration, website deployment, and containerized application delivery.

The project uses AWS services and industry-relevant DevOps tools to demonstrate an end-to-end infrastructure and deployment workflow.

## 🎯 Project Objectives

- Provision AWS infrastructure using Terraform.
- Configure and manage Linux servers using Ansible.
- Build and deploy Docker containers.
- Automate CI/CD workflows using Jenkins.
- Host a website on AWS EC2 using Nginx.
- Maintain source code using Git and GitHub.

## 🏗️ Architecture

```mermaid
flowchart TD
    A[GitHub Repository] --> B[Jenkins CI/CD]
    B --> C[Build Docker Image]
    C --> D[Deploy Docker Container]
    D --> E[Health Check]
    F[Terraform] --> G[AWS VPC and EC2]
    H[Ansible] --> I[Configure EC2]
    G --> I
    I --> J[Nginx Web Server]
    J --> K[CloudSphere Website]
```

Terraform provisions AWS infrastructure, while Ansible configures the EC2 web server. Jenkins separately builds and validates the Docker-based deployment.

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | Amazon Web Services |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| CI/CD | Jenkins |
| Containerization | Docker |
| Operating System | Ubuntu Linux |
| Web Server | Nginx |
| Version Control | Git, GitHub |
| Networking | VPC, Public Subnet, Internet Gateway |
| Storage / State | Amazon S3 |

## ☁️ AWS Infrastructure

The project uses the following AWS resources:

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- IAM Role
- Amazon S3 for Terraform Remote State

**AWS Region:** ap-south-1 (Mumbai)

**EC2 Instance:** CloudSphere-Web-Server-01

**Operating System:** Ubuntu Linux

**Web Server:** Nginx

## 🏗️ Terraform

Terraform is used to provision and manage AWS infrastructure through reusable modules.

Implemented modules:

- VPC Module
- Security Group Module
- EC2 Module

Key features:

- Infrastructure as Code
- Modular Terraform configuration
- Remote state stored in S3
- State locking using S3 lockfile
- Environment-specific variable files

Validation:

```bash
terraform init
terraform validate
terraform state list
```

## ⚙️ Ansible Automation

Ansible automates server configuration and website deployment.

Implemented tasks:

- Nginx installation
- Nginx configuration management
- Nginx configuration validation
- Nginx service management
- Website deployment
- Website verification

Deployment command:

```bash
ansible-playbook ansible/playbooks/deploy-terraform-web.yml
```

The deployment was tested successfully with zero failed tasks.

## 🐳 Docker

Docker packages the CloudSphere website using an Nginx-based container image.

Implemented features:

- Custom Dockerfile
- Nginx-based Docker image
- Container deployment
- Port mapping
- Container health checks

## 🚀 Jenkins CI/CD Pipeline

Jenkins is configured on Ubuntu Linux to automate the CI/CD workflow.

Pipeline stages:

1. Checkout Source Code
2. Verify Linux Tools
3. Verify Website Files
4. Build Docker Image
5. Verify Docker Image
6. Deploy Docker Container
7. Verify Application Deployment
8. Check Container Health

The pipeline was successfully executed, and the Docker container health check reported healthy.

## 📁 Project Structure

```text
CloudSphere-Enterprise/
│
├── .github/
├── ansible/
│   ├── playbooks/
│   └── roles/
│
├── app/
│   └── index.html
│
├── aws/
├── docker/
├── documentation/
├── scripts/
│
├── terraform/
│   ├── modules/
│   │   ├── vpc/
│   │   ├── ec2/
│   │   └── security-group/
│   ├── dev.tfvars.example
│   └── prod.tfvars.example
│
├── Dockerfile
├── Jenkinsfile
├── ansible.cfg
└── .gitignore
```

## 🌐 Live Application

**CloudSphere Enterprise Website**

http://13.232.190.112

The website showcases:

- Cloud Infrastructure
- DevOps Automation
- CI/CD Deployment
- Containerization
- Monitoring and Operations
- Cloud Security

## 🔐 Security Practices

- SSH access restricted through Security Group rules.
- IAM roles used for AWS resource access.
- Sensitive credentials excluded from Git.
- Terraform state maintained in a remote S3 backend.
- Private SSH keys are not stored in the GitHub repository.

## 📚 Key Learning Outcomes

Through this project, I gained practical exposure to:

- AWS cloud infrastructure management.
- Terraform-based infrastructure provisioning.
- Linux administration and SSH connectivity.
- Ansible playbooks and roles.
- Docker image building and container management.
- Jenkins pipeline creation and execution.
- Git and GitHub version control.
- Application deployment and health verification.

## 👨‍💻 Author

**Kartik Ravindra Raut**

Aspiring AWS Cloud Engineer | DevOps Engineer

GitHub: https://github.com/kartik200520

---

*CloudSphere Enterprise – Building Reliable Cloud Infrastructure.*

**Project Year: 2026**
