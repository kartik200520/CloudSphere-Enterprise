
resource "aws_vpc" "cloudsphere_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = false

  tags = {
    Name = "CloudSphere-VPC"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.cloudsphere_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name = "Public-subnet-cloudsphere"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.cloudsphere_vpc.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Name = "private-subnet-cloudsphere"
  }
}

resource "aws_internet_gateway" "cloudsphere_igw" {
  vpc_id = aws_vpc.cloudsphere_vpc.id

  tags = {
    Name = "CloudSphere-IGW"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.cloudsphere_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.cloudsphere_igw.id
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

resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_association" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
}
