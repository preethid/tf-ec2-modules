output "ec2_public_ip" {
   value = module.ec2.ip.public_ip
}
output "subnet_id"{
   value = module.vpc.subnet.id
}
