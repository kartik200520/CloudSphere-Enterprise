output "instance_id" {
  description = "CloudSphere EC2 Instance ID"
  value       = aws_instance.cloudsphere_web_server.id
}

output "public_ip" {
  description = "CloudSphere EC2 Public IP"
  value       = aws_instance.cloudsphere_web_server.public_ip
}

output "private_ip" {
  description = "CloudSphere EC2 Private IP"
  value       = aws_instance.cloudsphere_web_server.private_ip
}