locals {
  trusted_cidr = can(regex("/\\d+$", var.my_public_ip)) ? var.my_public_ip : "${var.my_public_ip}/32"
}

resource "aws_security_group" "public_sg" {
  name        = "demo-sg"
  description = "Allow SSH inbound traffic"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [local.trusted_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "demo-sg"
  }
}

resource "aws_security_group" "private_sg" {
  name        = "private-app-sg"
  vpc_id      = var.vpc_id
  description = "Allow SSH from Bastion Host only"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group_rule" "private_ssh_from_public" {
  description              = "Allow SSH from bastion host"
  type                     = "ingress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  security_group_id        = aws_security_group.private_sg.id
  source_security_group_id = aws_security_group.public_sg.id
}
