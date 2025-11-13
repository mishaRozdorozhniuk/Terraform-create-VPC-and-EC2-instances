# VPC

resource "aws_vpc" "demo" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "demo-vpc"
  }
}

resource "aws_subnet" "subnet_private" {
  vpc_id                  = aws_vpc.demo.id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = "eu-central-1a"

  tags = {
    Name = "demo-subnet-private"
  }
}

resource "aws_subnet" "subnet_public" {
  vpc_id                  = aws_vpc.demo.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = "eu-central-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "demo-subnet-public"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.demo.id
  tags = {
    Name = "demo-rt"
  }
}

resource "aws_route" "public_internet_route" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.subnet_public.id
  route_table_id = aws_route_table.public.id
}

# 1. Route Table for Private Subnets
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.demo.id
  tags = { Name = "Private-RT" }
}

resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.ngw.id
}

# 3. Association
resource "aws_route_table_association" "private_association" {
  subnet_id      = aws_subnet.subnet_private.id
  route_table_id = aws_route_table.private.id
}

resource "aws_nat_gateway" "ngw" {
  subnet_id = aws_subnet.subnet_public.id

  allocation_id = aws_eip.ngw_eip.allocation_id

  tags = {
    Name = "Demo-NGW"
  }
}

resource "aws_eip" "ngw_eip" {
  domain     = "vpc"
  depends_on = [aws_internet_gateway.igw]

  tags = {
    Name = "Demo-NAT-EIP"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.demo.id
  tags = { Name = "my-igw" }
}
