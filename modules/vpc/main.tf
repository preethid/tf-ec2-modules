resource "aws_vpc" "ownvpc" {
 cidr_block           = var.vpc_cidr_block
 enable_dns_support   = true
 enable_dns_hostnames = true
 tags = {
   Name = "${var.env}-vpc"
}
}
resource "aws_subnet" "ownsubnet" {
 vpc_id            = aws_vpc.ownvpc.id
 cidr_block        = var.subnet_cidr_block
 availability_zone = var.availability_zone
 map_public_ip_on_launch = true
 tags = {
   Name = "${var.env}-subnet"}
}
resource "aws_internet_gateway" "ownigw" {
 vpc_id = aws_vpc.ownvpc.id
 tags = {
   Name = "${var.env}-igw"
 }
}
resource "aws_route_table" "ownrt" {
 vpc_id = aws_vpc.ownvpc.id
 route {
   cidr_block = "0.0.0.0/0"
   gateway_id = aws_internet_gateway.ownigw.id
 }
 tags = {
   Name = "${var.env}-rt"
 }
}
resource "aws_route_table_association" "ownrta" {
 subnet_id      = aws_subnet.ownsubnet.id
 route_table_id = aws_route_table.ownrt.id
}