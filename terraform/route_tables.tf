resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.cloudsphere_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "igw-073d1aae41771b4f7"
  }

  tags = {
    Name = "CloudSphere-Public-RT"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.cloudsphere_vpc.id

  tags = {
    Name = "CloudSphere-Private-RT"
  }
}