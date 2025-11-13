variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "my_public_ip" {
  description = "Trusted public IP (plain address or CIDR) allowed to reach the bastion host"
  type        = string
}
