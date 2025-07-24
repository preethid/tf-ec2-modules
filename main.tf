terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.4.0"
    }
  }
  #   backend "s3" {
  #    bucket         = "tf-bucket-01111"
  #    key            = "terraform.tfstate"
  #    region         = "ap-south-1"
  #    encrypt        = true
  #    dynamodb_table = "dynamo-table-1"
  #    acl            = "private"
  #  }
}

provider "aws" {
  # Configuration options
  #     region     = "us-west-2"
  #   access_key = "my-access-key"
  #   secret_key = "my-secret-key"
}

module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr_block      = var.vpc_cidr_block
  subnet_cidr_block   = var.subnet_cidr_block
  availability_zone   = var.availability_zone
  env                 = var.env
  
}

module "ec2" {
  source              = "./modules/ec2"
  vpc_id              = module.vpc.vpc_id
  subnet_id           = module.vpc.subnet_id
  instance_type       = var.instance_type
  env                 = var.env
  
}