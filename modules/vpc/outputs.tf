# output "subnet"{
#      value = aws_subnet.subnet
# }
output "vpc_id" {
description = "The VPC ID"
value       = aws_vpc.ownvpc.id
}
output "subnet_id" {
value = aws_subnet.ownsubnet.id
}