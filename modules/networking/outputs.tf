# VPC ID
output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

# First Public Subnet ID
output "public_subnet_1_id" {
  description = "ID of first public subnet"
  value       = aws_subnet.public_1.id
}

# Second Public Subnet ID
output "public_subnet_2_id" {
  description = "ID of second public subnet"
  value       = aws_subnet.public_2.id
}

# Internet Gateway ID
output "internet_gateway_id" {
  description = "ID of Internet Gateway"
  value       = aws_internet_gateway.main.id
}