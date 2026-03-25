terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.37.0"
    }
  }
  #   backend "s3" {
  #    bucket         = "amzn-s3-bucket-2426"
  #    key            = "terraform.tfstate"
  #    region         = "ap-south-1"
  #    encrypt        = true
  #    dynamodb_table = "tf-state"
  #    acl            = "private"
  #  }

}

provider "aws" {
  region = "ap-south-1"
}


module "vpc" {
  source = "./modules/vpc"
  env = var.env
  vpc_cidr_block = var.vpc_cidr_block
  subnet_cidr_block = var.subnet_cidr_block
  availability_zone = var.availability_zone
}

module "ec2" {
  source = "./modules/ec2"
  env = var.env
  instance_type = var.instance_type
  vpc_id = module.vpc.vpc_id
  subnet_id = module.vpc.subnet_id
} 