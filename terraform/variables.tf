variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.10.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.10.2.0/24"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ami" {
  type    = string
  default = "ami-0f78f0f0c76cef16f"
}

variable "key_name" {
  description = "AWS key pair name for EC2 instances"
  type        = string
  default     = "mykhailo-ssh"
}

variable "my_public_ip" {
  description = "Public IP or CIDR that is allowed to SSH into the bastion host"
  type        = string
  default     = "31.61.246.82"
}
