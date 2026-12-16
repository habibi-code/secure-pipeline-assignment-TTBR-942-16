resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Restricted security group"

  ingress {
    description = "SSH from trusted private network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/24"]
  }
}