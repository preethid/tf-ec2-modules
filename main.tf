terraform {
#     backend "s3" {
#    bucket         = "my-terraform-state-bucket-1123"
#    key            = "terraform.tfstate"
#    region         = "ap-south-1"
#    encrypt        = true
#    dynamodb_table = "terraform-state-lock"
#    acl            = "private"
#  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.13.0"
    }
  }
}

provider "aws" {
  
}

module "vpc" {
  source = "./modules/vpc"
  vpc_cidr_block = var.vpc_cidr_block
  subnet_cidr_block = var.subnet_cidr_block
  env=var.env
  availability_zone = var.availability_zone
}

module "ec2" {
  source = "./modules/ec2"
  vpc_id = module.vpc.vpc.id
  subnet_id = module.vpc.subnet.id
  instance_type = var.instance_type
  env=var.env
}