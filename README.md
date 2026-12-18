
# AWS Infrastructure Automation Using Terraform and GitHub Actions

## Project Overview

This project demonstrates how to automate AWS infrastructure provisioning using Terraform and GitHub Actions.

The infrastructure is deployed in the AWS Mumbai region (ap-south-1).

Terraform is used to create and manage AWS resources through reusable modules. GitHub Actions is used to automate Terraform formatting, validation, and planning whenever code is pushed to the main branch.

AWS IAM OIDC authentication is configured to allow GitHub Actions to securely access AWS without storing long-term AWS access keys.

The project also uses an Amazon S3 bucket as a remote Terraform state backend.


## Project Objectives

The main objectives of this project are:

1. Automate AWS infrastructure provisioning using Terraform.
2. Create reusable Terraform modules for networking, compute, and storage.
3. Deploy an Ubuntu EC2 instance with an Nginx web server.
4. Create an Amazon S3 bucket with security configurations.
5. Configure remote Terraform state management using Amazon S3.
6. Integrate Terraform with GitHub Actions.
7. Configure AWS OIDC authentication for secure GitHub Actions access.
8. Implement custom IAM permissions following the principle of least privilege.
9. Automate Terraform formatting, validation, and planning.
10. Restrict SSH access to an authorized IP address.


## AWS Infrastructure

The following AWS resources are provisioned using Terraform:

| AWS Resource | Configuration |
|---|---|
| Region | ap-south-1 (Mumbai) |
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Internet Gateway | Configured |
| Route Table | Public routing |
| EC2 Instance | Ubuntu, t3.micro |
| Web Server | Nginx |
| Security Group | HTTP 80 and restricted SSH 22 |
| Application Storage | Amazon S3 |
| Terraform Backend | Amazon S3 |

### Security Configuration

- HTTP traffic is allowed on port 80.
- SSH traffic is restricted to the authorized IP address.
- S3 public access is blocked.
- S3 bucket versioning is enabled.
- S3 server-side encryption uses AES-256.
- GitHub Actions authenticates with AWS using OIDC.


## Project Folder Structure

```text
aws-terraform-project-03/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── compute/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── storage/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── versions.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── .gitignore
└── README.md
```

### Module Description

| Module | Responsibility |
|---|---|
| networking | Creates VPC, subnets, Internet Gateway, and route tables |
| compute | Creates EC2 instance and security group |
| storage | Creates application S3 bucket |

### Root Terraform Files

- `versions.tf` – Terraform and AWS provider configuration, including the remote backend.
- `main.tf` – Calls the reusable Terraform modules.
- `variables.tf` – Defines input variables.
- `outputs.tf` – Displays important infrastructure outputs.
- `terraform.tfvars` – Contains environment-specific variable values.
- `.gitignore` – Prevents sensitive and generated files from being committed.


## Tools and Technologies

The following tools and technologies are used in this project:

| Tool / Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code (IaC) |
| AWS | Cloud infrastructure provider |
| Amazon EC2 | Virtual machine hosting |
| Amazon VPC | Network isolation |
| Amazon S3 | Application storage and Terraform remote state |
| IAM | Access control and permissions |
| GitHub | Source code management |
| GitHub Actions | CI/CD automation |
| AWS OIDC | Secure authentication from GitHub Actions |
| Ubuntu | EC2 operating system |
| Nginx | Web server |
| Visual Studio Code | Code editor |
| Git | Version control |


## CI/CD Pipeline Using GitHub Actions

GitHub Actions is integrated with Terraform to automate infrastructure validation and planning.

### Workflow File

`.github/workflows/terraform.yml`

### Pipeline Stages

1. **Checkout Repository** – Downloads the source code from GitHub.
2. **Setup Terraform** – Installs Terraform in the GitHub Actions runner.
3. **Configure AWS Credentials** – Authenticates with AWS using OIDC.
4. **Verify AWS Identity** – Checks the authenticated AWS identity.
5. **Terraform Format** – Checks Terraform code formatting.
6. **Terraform Init** – Initializes Terraform and connects to the remote backend.
7. **Terraform Validate** – Validates Terraform configuration.
8. **Terraform Plan** – Checks the infrastructure changes.

### Pipeline Trigger

The workflow runs automatically when:

- Code is pushed to the `main` branch.
- A pull request is created targeting the `main` branch.

### Deployment Strategy

Terraform Plan runs automatically through GitHub Actions.

Terraform Apply is performed manually after reviewing the proposed changes. This prevents unintended infrastructure modifications.


## AWS OIDC Authentication and IAM Security

This project uses OpenID Connect (OIDC) to establish secure authentication between GitHub Actions and AWS.

### OIDC Authentication Flow

1. GitHub Actions requests an OIDC token.
2. AWS IAM verifies the GitHub identity.
3. AWS STS provides temporary security credentials.
4. GitHub Actions uses these credentials to access AWS resources.

### IAM Configuration

- IAM Role: `GitHubActions-Terraform-Role`
- Authentication: GitHub OIDC
- AWS Region: `ap-south-1`
- Custom IAM policy: `GitHubActions-Terraform-Limited-Access`

### Security Best Practices

- Avoid storing AWS access keys in GitHub.
- Use temporary credentials through OIDC.
- Follow the principle of least privilege.
- Restrict the IAM role trust policy to the intended repository and branch.
- Keep Terraform state files and sensitive variable files out of GitHub.
- Restrict SSH access to an authorized IP address.


## Deployment and Verification

### Terraform Deployment

The infrastructure is provisioned using the following Terraform commands:

Initialize Terraform:

```bash
terraform init
```

Check Terraform formatting:

```bash
terraform fmt -recursive
```

Validate Terraform configuration:

```bash
terraform validate
```

Review infrastructure changes:

```bash
terraform plan
```

Apply infrastructure changes:

```bash
terraform apply
```

View Terraform outputs:

```bash
terraform output
```

### Verification

The following checks were completed successfully:

- AWS VPC and networking resources created successfully.
- EC2 Ubuntu instance deployed successfully.
- Nginx web server running successfully.
- Website accessible through the EC2 public IP.
- Application S3 bucket created with security settings.
- Terraform remote state stored in Amazon S3.
- AWS OIDC authentication working.
- GitHub Actions workflow completed successfully.
- SSH access restricted to an authorized IP address.

### Application URL

http://13.234.118.255


## Project Architecture

The project follows this infrastructure automation architecture:

```text
Developer
    |
    | Git Push
    v
GitHub Repository
    |
    v
GitHub Actions Workflow
    |
    | OIDC Authentication
    v
AWS IAM Role
    |
    v
Terraform
    |
    +-----------------------+
    |                       |
    v                       v
AWS Networking          AWS Storage
    |                       |
    v                       v
VPC and Subnets          S3 Bucket
    |
    v
Internet Gateway
    |
    v
Route Table
    |
    v
Security Group
    |
    v
EC2 Ubuntu Instance
    |
    v
Nginx Web Server
    |
    v
Web Browser
```

### Terraform State Management

Terraform state is stored remotely in Amazon S3.

This allows Terraform to maintain infrastructure state outside the local development machine.


## Conclusion

This project demonstrates practical implementation of Infrastructure as Code using Terraform and CI/CD automation using GitHub Actions.

It covers AWS infrastructure provisioning, reusable Terraform modules, remote state management, secure OIDC authentication, IAM permissions, and automated Terraform validation and planning.

This project provides hands-on experience with real-world DevOps and cloud infrastructure automation practices.

## Author

**DevOps and Cloud Infrastructure Project**

Technologies: AWS | Terraform | GitHub Actions | Linux | Git

## Project Status

**Current deployment successfully completed and verified on December 18, 2026.**

Infrastructure was provisioned in AWS Mumbai (`ap-south-1`) using Terraform.

### Current AWS Resources

| Resource | Deployment details |
|---|---|
| VPC | `10.0.0.0/16` |
| Public subnets | Two |
| EC2 instance | `t3.micro` |
| Elastic IP | `15.207.180.204` |
| Web server | Nginx — HTTP 200 verified |
| Security Group | HTTP port 80 |
| Application S3 bucket | `aws-terraform-project-03-dev-902771301981-storage` |
| Terraform backend | Remote S3 state with encryption and versioning |

### CI/CD Verification

- GitHub Actions AWS authentication using OIDC succeeded.
- Terraform formatting, initialization, validation, and planning succeeded.
- Manual workflow deployment with `confirm_apply=yes` succeeded.
- Terraform outputs and state were verified.
- Local Terraform plan reports no infrastructure changes.

The older screenshots below document earlier project stages and are retained as historical evidence.

## Project Screenshots

## Historical Project Evidence — December 10, 2026

### 1. Terraform VPC and Public Subnets

Historical Terraform configuration showing the VPC CIDR (10.0.0.0/16) and two public subnets. These screenshots document infrastructure-as-code, not currently deployed AWS resources.

![Terraform VPC and Subnets](screenshots/evidence/01-terraform-vpc-subnets.png)

### 2. Internet Gateway and Public Routing

Historical Terraform configuration showing the Internet Gateway, public route table, internet route, and subnet associations.

![Internet Gateway and Routing - Part 1](screenshots/evidence/02-terraform-internet-gateway-routing-1.png)

![Internet Gateway and Routing - Part 2](screenshots/evidence/02-terraform-internet-gateway-routing-2.png)

### 3. GitHub Repository Overview

![GitHub Repository Overview](screenshots/evidence/08-github-repository-overview.png)


### 1. AWS EC2 Instance
![AWS EC2 Instance](screenshots/evidence/02-ec2-instance.png)

### 2. Nginx Website
![Nginx Website](screenshots/evidence/03-nginx-website.png)

### 3. Amazon S3 Bucket
![Amazon S3 Bucket](screenshots/evidence/04-s3-bucket.png)

### 4. Amazon S3 Bucket Configuration
![S3 Bucket Configuration](screenshots/evidence/04-s3-bucket-details.png)

### 5. Terraform Plan
![Terraform Plan](screenshots/evidence/05-terraform-plan.png)

### 6. GitHub Actions Pipeline
![GitHub Actions](screenshots/evidence/06-github-actions.png)

### 7. Successful GitHub Actions Run — December 10, 2026

The GitHub Actions workflow completed successfully, including AWS OIDC authentication, Terraform initialization, validation, and planning. Terraform Apply was not executed.

![GitHub Actions Success - Screenshot 1](screenshots/evidence/07-github-actions-success-1.png)

![GitHub Actions Success - Screenshot 2](screenshots/evidence/07-github-actions-success-2.png)

![GitHub Actions Success - Screenshot 3](screenshots/evidence/07-github-actions-success-3.png)
