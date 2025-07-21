terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.4.0"
    }
  }
}

provider "aws" {
  # Configuration options
#     region     = "us-west-2"
#   access_key = "my-access-key"
#   secret_key = "my-secret-key"
}

resource "aws_instance" "web" {
  ami           = "ami-0a1235697f4afa8a4"
  instance_type = "t2.micro"

  tags = {
    Name = "tf"
  }
}

