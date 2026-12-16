resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Security group for lab testing"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}