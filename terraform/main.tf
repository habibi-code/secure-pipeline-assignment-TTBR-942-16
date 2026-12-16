variable "subnet_id" {
  type        = string
  description = "Existing private subnet ID"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID"
}

resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Restricted security group"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from trusted private network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/24"]
  }
}

resource "aws_network_interface" "web" {
  subnet_id       = var.subnet_id
  security_groups = [aws_security_group.web.id]

  tags = {
    Name = "secure-web-interface"
  }
}