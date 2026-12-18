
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

## Project Screenshots

The following screenshots document the current AWS deployment and Terraform automation completed on December 18, 2026.

All 29 screenshots are organized by project phase in the `screenshots/` directory.

### AWS Account, IAM and GitHub OIDC

- [01 github oidc provider](screenshots/01-AWS-Account-IAM/01-github-oidc-provider.png)
- [02 iam role created](screenshots/01-AWS-Account-IAM/02-iam-role-created.png)
- [03 iam role trust policy](screenshots/01-AWS-Account-IAM/03-iam-role-trust-policy.png)
- [05 terraform iam permissions policy](screenshots/01-AWS-Account-IAM/05-terraform-iam-permissions-policy.png)
- [06 iam role permissions attached](screenshots/01-AWS-Account-IAM/06-iam-role-permissions-attached.png)
- [09 iam user created](screenshots/01-AWS-Account-IAM/09-iam-user-created.png)
- [10 iam access key created](screenshots/01-AWS-Account-IAM/10-iam-access-key-created.png)
- [15 iam s3 get bucket policy permission](screenshots/01-AWS-Account-IAM/15-iam-s3-get-bucket-policy-permission.png)

### Terraform Setup and Validation

- [11 terraform init new backend](screenshots/02-Terraform-Setup/11-terraform-init-new-backend.png)
- [12 terraform validation](screenshots/02-Terraform-Setup/12-terraform-validation.png)
- [13 terraform security validation](screenshots/02-Terraform-Setup/13-terraform-security-validation.png)

### Terraform Infrastructure Deployment

- [14 terraform plan 15 resources](screenshots/03-Terraform-Infrastructure/14-terraform-plan-15-resources.png)
- [20 terraform partial state list](screenshots/03-Terraform-Infrastructure/20-terraform-partial-state-list.png)
- [21 terraform plan tainted s3 review](screenshots/03-Terraform-Infrastructure/21-terraform-plan-tainted-s3-review.png)
- [22 terraform s3 bucket untainted](screenshots/03-Terraform-Infrastructure/22-terraform-s3-bucket-untainted.png)
- [23 terraform plan after untaint](screenshots/03-Terraform-Infrastructure/23-terraform-plan-after-untaint.png)
- [24 terraform apply success](screenshots/03-Terraform-Infrastructure/24-terraform-apply-success.png)
- [26 terraform state list](screenshots/03-Terraform-Infrastructure/26-terraform-state-list.png)
- [27 ec2 instance public ip](screenshots/03-Terraform-Infrastructure/27-ec2-instance-public-ip.png)
- [28 nginx website http 200](screenshots/03-Terraform-Infrastructure/28-nginx-website-http-200.png)

### S3 Remote Backend and Security

- [04 terraform state s3 bucket](screenshots/04-S3-Backend/04-terraform-state-s3-bucket.png)
- [08 terraform backend updated](screenshots/04-S3-Backend/08-terraform-backend-updated.png)
- [25 s3 security verification](screenshots/04-S3-Backend/25-s3-security-verification.png)
- [29 terraform remote state s3](screenshots/04-S3-Backend/29-terraform-remote-state-s3.png)

### GitHub Actions CI/CD

- [07 github actions repository variables](screenshots/05-GitHub-Actions/07-github-actions-repository-variables.png)
- [30 github push new aws backend](screenshots/05-GitHub-Actions/30-github-push-new-aws-backend.png)
- [31 github actions terraform plan success](screenshots/05-GitHub-Actions/31-github-actions-terraform-plan-success.png)
- [32 github actions manual apply confirmation](screenshots/05-GitHub-Actions/32-github-actions-manual-apply-confirmation.png)

### Final Validation and Outputs

- [33 terraform final outputs state git clean](screenshots/06-Validation-Outputs/33-terraform-final-outputs-state-git-clean.png)

## Deployment Verification

- AWS region: `ap-south-1` (Mumbai).
- Terraform infrastructure deployment completed successfully.
- GitHub Actions AWS authentication through OIDC succeeded.
- Manual Terraform Apply workflow succeeded.
- Nginx website returned HTTP 200.
- Terraform remote state is stored in an encrypted, versioned S3 bucket.
- Final Terraform outputs and state were verified.
- Local Terraform plan reported no infrastructure changes.

See [Project03_Evidence.md](docs/Project03_Evidence.md) for the complete screenshot index.
