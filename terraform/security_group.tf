resource "aws_security_group" "cloudsphere_web_sg" {
  name        = "CloudSphere-Web-SG"
  description = "CloudSphere Web Server Security Group"
  vpc_id      = aws_vpc.cloudsphere_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["111.125.228.113/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}