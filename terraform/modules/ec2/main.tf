resource "aws_instance" "cloudsphere_web_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name

  iam_instance_profile = var.iam_instance_profile

  monitoring = false

  tags = {
    Name = var.instance_name
  }
}