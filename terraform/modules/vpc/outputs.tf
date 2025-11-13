output "vpc_id" {
  value = aws_vpc.demo.id
}

output "vpc_cidr" {
  value = aws_vpc.demo.cidr_block
}

output "private_subnet_id" {
  value = aws_subnet.subnet_private.id
}

output "public_subnet_id" {
  value = aws_subnet.subnet_public.id
}
