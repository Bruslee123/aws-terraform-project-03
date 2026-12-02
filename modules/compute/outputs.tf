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

# EC2 Public IP
output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web.public_ip
}

# EC2 Public DNS
output "public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.web.public_dns
}