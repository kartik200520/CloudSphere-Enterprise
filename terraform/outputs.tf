output "vpc_id" {
  description = "CloudSphere VPC ID"
  value       = aws_vpc.cloudsphere_vpc.id
}

output "public_subnet_id" {
  description = "CloudSphere Public Subnet ID"
  value       = aws_subnet.public_subnet.id
}

output "private_subnet_id" {
  description = "CloudSphere Private Subnet ID"
  value       = aws_subnet.private_subnet.id
}

output "internet_gateway_id" {
  description = "CloudSphere Internet Gateway ID"
  value       = aws_internet_gateway.cloudsphere_igw.id
}

output "security_group_id" {
  description = "CloudSphere Web Security Group ID"
  value       = aws_security_group.cloudsphere_web_sg.id
}