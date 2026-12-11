output "security_group_id" {
  description = "CloudSphere Web Security Group ID"
  value       = aws_security_group.cloudsphere_web_sg.id
}