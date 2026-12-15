output "aws_region" {
  description = "AWS region used for deployment"
  value       = var.aws_region
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

# Security Group ID
output "security_group_id" {
  description = "EC2 Security Group ID"
  value       = module.compute.security_group_id
}

# EC2 Instance ID
output "instance_id" {
  description = "EC2 Instance ID"
  value       = module.compute.instance_id
}

# EC2 Public IP
output "public_ip" {
  description = "EC2 Public IP Address"
  value       = module.compute.public_ip
}

# EC2 Public DNS
output "public_dns" {
  description = "EC2 Public DNS Name"
  value       = module.compute.public_dns
}

# S3 Bucket Name
output "s3_bucket_name" {
  description = "Name of the application S3 bucket"
  value       = module.storage.bucket_name
}

# S3 Bucket ARN
output "s3_bucket_arn" {
  description = "ARN of the application S3 bucket"
  value       = module.storage.bucket_arn
}

# S3 Bucket Regional Domain
output "s3_bucket_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = module.storage.bucket_domain_name
}

# Elastic IP Allocation ID
output "eip_allocation_id" {
  description = "Elastic IP Allocation ID"
  value       = module.compute.eip_allocation_id
}