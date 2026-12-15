# Security Group ID
output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = aws_security_group.web_sg.id
}

# EC2 Instance ID
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

# EC2 Elastic Public IP
output "public_ip" {
  description = "Elastic IP address of the EC2 instance"
  value       = aws_eip.web.public_ip
}

# EC2 Public DNS
output "public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_eip.web.public_dns
}

# Elastic IP Allocation ID
output "eip_allocation_id" {
  description = "Allocation ID of the Elastic IP"
  value       = aws_eip.web.id
}