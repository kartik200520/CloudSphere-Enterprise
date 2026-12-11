resource "aws_instance" "cloudsphere_web_server" {
  ami                    = "ami-02254f23edf01d2b6"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.cloudsphere_web_sg.id]
  key_name               = "CloudSphere-Key"

  iam_instance_profile = "CloudSphere-EC2-Role"

  monitoring = false

  tags = {
    Name = "CloudSphere-Web-Server-01"
  }
}