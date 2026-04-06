provider "aws" {
  region = var.region
}

resource "aws_instance" "app_server" {
  ami           = "ami-07216ac99dc46a187" # Ubuntu (ap-south-1)
  instance_type = "t3.small"
  key_name      = "Nikunj-Aws"

  security_groups = [aws_security_group.app_sg.name]

  user_data = file("userdata.sh")

  tags = {
    Name = "Flask-Node-App"
  }
}

resource "aws_security_group" "app_sg" {
  name = "app-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}