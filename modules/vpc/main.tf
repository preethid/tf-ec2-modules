resource "aws_vpc" "main" {
 cidr_block           = var.vpc_cidr_block
 enable_dns_support   = true
 enable_dns_hostnames = true
 tags = {
   Name = "${var.env}-vpc"
}
}
resource "aws_subnet" "subnet" {
 vpc_id            = aws_vpc.main.id
 cidr_block        = var.subnet_cidr_block
 availability_zone = var.availability_zone
 map_public_ip_on_launch = true
 tags = {
   Name = "${var.env}-subnet"}
}
resource "aws_internet_gateway" "igw" {
 vpc_id = aws_vpc.main.id
 tags = {
   Name = "${var.env}-igw"
 }
}
resource "aws_route_table" "public_rt" {
 vpc_id = aws_vpc.main.id
 route {
   cidr_block = "0.0.0.0/0"
   gateway_id = aws_internet_gateway.igw.id
 }
 tags = {
   Name = "${var.env}-rt"
 }
}
resource "aws_route_table_association" "public_assoc" {
 subnet_id      = aws_subnet.subnet.id
 route_table_id = aws_route_table.public_rt.id
}
