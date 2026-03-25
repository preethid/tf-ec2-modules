output "ec2_public_ip" {
   value = module.ec2.public_ip
}
output "subnet_id"{
   value = module.vpc.subnet_id
}