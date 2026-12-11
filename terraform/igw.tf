resource "aws_internet_gateway" "cloudsphere_igw" {
  vpc_id = aws_vpc.cloudsphere_vpc.id

  tags = {
    Name = "CloudSphere-IGW"
  }
}