variable "instance_type" {
  type = string
}

variable "ami" {
  type = string
}

variable "key_name" {
  description = "AWS key pair name for EC2 instances"
  type        = string
}

variable "private_subnet_id" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_security_group_id" {
  type = string
}

variable "public_security_group_id" {
  type = string
}
