data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  # Filters to get Amazon Linux 2
  filter {
    name = "name"
    // values = ["amzn2-ami-kernel-*-x86_64-gp2"]
    values = ["al2023-ami-2023.*.1-kernel-6.1-x86_64"]
  }
}


resource "aws_security_group" "web_sg" {
  name        = "${var.env}-web-sg"
  description = "Allow HTTP and SSH traffic"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-web-sg"
  }
}

resource "aws_instance" "webserver" {

  ami                         = data.aws_ami.latest_amazon_linux.id
  instance_type               = var.instance_type
  associate_public_ip_address = true
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = "aws"
  user_data                   = file("userdata.sh")

  tags = {
    Name = "${var.env}-Webserver"
  }
}

output "ip" {
  value = aws_instance.webserver.private_ip
}