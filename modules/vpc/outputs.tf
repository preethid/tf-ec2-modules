output "subnet"{
     value = aws_subnet.ownsubnet
}
output "vpc" {
description = "The VPC ID"
value       = aws_vpc.ownvpc
}
