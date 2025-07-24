output "subnet"{
     value = aws_subnet.subnet
}
output "vpc_id" {
description = "The VPC ID"
value       = aws_vpc.main.id
}
output "subnet_id" {
value = aws_subnet.subnet.id
}
