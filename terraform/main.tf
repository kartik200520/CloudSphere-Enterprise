resource "aws_vpc" "cloudsphere_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = false

  tags = {
    Name = "CloudSphere-VPC"
  }
}