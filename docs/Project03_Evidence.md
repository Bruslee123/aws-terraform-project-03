# Project-03 Evidence Document

**Project:** AWS Infrastructure Automation Using Terraform and GitHub Actions

**Evidence date:** December 18, 2026

## Project Overview

This document indexes the screenshots supporting the AWS infrastructure deployment, Terraform configuration, S3 remote state, IAM security, and GitHub Actions automation.

**Total screenshots: 29**

## Evidence Index

## AWS Account, IAM and GitHub OIDC

| Screenshot | Evidence |
|---|---|
| [01-github-oidc-provider.png](../screenshots/01-AWS-Account-IAM/01-github-oidc-provider.png) | 01 github oidc provider |
| [02-iam-role-created.png](../screenshots/01-AWS-Account-IAM/02-iam-role-created.png) | 02 iam role created |
| [03-iam-role-trust-policy.png](../screenshots/01-AWS-Account-IAM/03-iam-role-trust-policy.png) | 03 iam role trust policy |
| [05-terraform-iam-permissions-policy.png](../screenshots/01-AWS-Account-IAM/05-terraform-iam-permissions-policy.png) | 05 terraform iam permissions policy |
| [06-iam-role-permissions-attached.png](../screenshots/01-AWS-Account-IAM/06-iam-role-permissions-attached.png) | 06 iam role permissions attached |
| [09-iam-user-created.png](../screenshots/01-AWS-Account-IAM/09-iam-user-created.png) | 09 iam user created |
| [10-iam-access-key-created.png](../screenshots/01-AWS-Account-IAM/10-iam-access-key-created.png) | 10 iam access key created |
| [15-iam-s3-get-bucket-policy-permission.png](../screenshots/01-AWS-Account-IAM/15-iam-s3-get-bucket-policy-permission.png) | 15 iam s3 get bucket policy permission |

## Terraform Setup and Validation

| Screenshot | Evidence |
|---|---|
| [11-terraform-init-new-backend.png](../screenshots/02-Terraform-Setup/11-terraform-init-new-backend.png) | 11 terraform init new backend |
| [12-terraform-validation.png](../screenshots/02-Terraform-Setup/12-terraform-validation.png) | 12 terraform validation |
| [13-terraform-security-validation.png](../screenshots/02-Terraform-Setup/13-terraform-security-validation.png) | 13 terraform security validation |

## Terraform Infrastructure Deployment

| Screenshot | Evidence |
|---|---|
| [14-terraform-plan-15-resources.png](../screenshots/03-Terraform-Infrastructure/14-terraform-plan-15-resources.png) | 14 terraform plan 15 resources |
| [20-terraform-partial-state-list.png](../screenshots/03-Terraform-Infrastructure/20-terraform-partial-state-list.png) | 20 terraform partial state list |
| [21-terraform-plan-tainted-s3-review.png](../screenshots/03-Terraform-Infrastructure/21-terraform-plan-tainted-s3-review.png) | 21 terraform plan tainted s3 review |
| [22-terraform-s3-bucket-untainted.png](../screenshots/03-Terraform-Infrastructure/22-terraform-s3-bucket-untainted.png) | 22 terraform s3 bucket untainted |
| [23-terraform-plan-after-untaint.png](../screenshots/03-Terraform-Infrastructure/23-terraform-plan-after-untaint.png) | 23 terraform plan after untaint |
| [24-terraform-apply-success.png](../screenshots/03-Terraform-Infrastructure/24-terraform-apply-success.png) | 24 terraform apply success |
| [26-terraform-state-list.png](../screenshots/03-Terraform-Infrastructure/26-terraform-state-list.png) | 26 terraform state list |
| [27-ec2-instance-public-ip.png](../screenshots/03-Terraform-Infrastructure/27-ec2-instance-public-ip.png) | 27 ec2 instance public ip |
| [28-nginx-website-http-200.png](../screenshots/03-Terraform-Infrastructure/28-nginx-website-http-200.png) | 28 nginx website http 200 |

## S3 Remote Backend and Security

| Screenshot | Evidence |
|---|---|
| [04-terraform-state-s3-bucket.png](../screenshots/04-S3-Backend/04-terraform-state-s3-bucket.png) | 04 terraform state s3 bucket |
| [08-terraform-backend-updated.png](../screenshots/04-S3-Backend/08-terraform-backend-updated.png) | 08 terraform backend updated |
| [25-s3-security-verification.png](../screenshots/04-S3-Backend/25-s3-security-verification.png) | 25 s3 security verification |
| [29-terraform-remote-state-s3.png](../screenshots/04-S3-Backend/29-terraform-remote-state-s3.png) | 29 terraform remote state s3 |

## GitHub Actions CI/CD

| Screenshot | Evidence |
|---|---|
| [07-github-actions-repository-variables.png](../screenshots/05-GitHub-Actions/07-github-actions-repository-variables.png) | 07 github actions repository variables |
| [30-github-push-new-aws-backend.png](../screenshots/05-GitHub-Actions/30-github-push-new-aws-backend.png) | 30 github push new aws backend |
| [31-github-actions-terraform-plan-success.png](../screenshots/05-GitHub-Actions/31-github-actions-terraform-plan-success.png) | 31 github actions terraform plan success |
| [32-github-actions-manual-apply-confirmation.png](../screenshots/05-GitHub-Actions/32-github-actions-manual-apply-confirmation.png) | 32 github actions manual apply confirmation |

## Final Validation and Outputs

| Screenshot | Evidence |
|---|---|
| [33-terraform-final-outputs-state-git-clean.png](../screenshots/06-Validation-Outputs/33-terraform-final-outputs-state-git-clean.png) | 33 terraform final outputs state git clean |
