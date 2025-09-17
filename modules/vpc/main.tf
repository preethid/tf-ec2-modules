# 1) create a vpc
resource "aws_vpc" "ownvpc" {
  cidr_block = var.vpc_cidr_block
  tags={
    Name="${var.env}-vpc"
  }
}
# 2) create a subnet
resource "aws_subnet" "ownsubnet" {
  vpc_id     = aws_vpc.ownvpc.id
  cidr_block = var.vpc_cidr_block
availability_zone=var.availability_zone


  tags = {
    Name = "${var.env}-subnet"
  }
}
#3) igw
resource "aws_internet_gateway" "ownigw" {
  vpc_id = aws_vpc.ownvpc.id


  tags = {
    Name = "${var.env}-igw"
  }
}

# 4) route table
resource "aws_route_table" "ownrt" {
  vpc_id = aws_vpc.ownvpc.id


  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ownigw.id
  }
  tags={
    Name: "${var.env}-rt"
  }
}

# 5) associate rt
resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.ownsubnet.id
  route_table_id = aws_route_table.ownrt.id
}
