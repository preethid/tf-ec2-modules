# 6) security rule
resource "aws_security_group" "mywebsecurity" {
  name        = "ownsecurityrules"
  description = "Allow TLS inbound traffic"
  vpc_id      = var.vpc_id
 
   ingress {
    description      = "SSH"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
     }
  ingress {
    description      = "HTTP"
    from_port        = 8080
    to_port          = 8080
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
     }


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }


  tags = {
    Name = "${var.env}-sg"
  }
}
data "aws_ami" "latest_amazon_linux" {
 most_recent = true
 owners      = ["amazon"]
 # Filters to get Amazon Linux 2
 filter {
   name   = "name"
   //values = ["amzn2-ami-kernel-*-x86_64-gp2"]
   values = ["al2023-ami-2023.*-kernel-*-x86_64"]
 }
}


resource "aws_instance" "web" {
    //count = 2

  //ami           = "ami-0b982602dbb32c5bd"
  ami = data.aws_ami.latest_amazon_linux.id
  instance_type = var.instance_type
  subnet_id=var.subnet_id
  associate_public_ip_address =true
   vpc_security_group_ids = [aws_security_group.mywebsecurity.id]
   key_name="aws"
   user_data=file("server-script.sh")

  tags = {
    Name = "${terraform.workspace}-web-server"
  }
}
