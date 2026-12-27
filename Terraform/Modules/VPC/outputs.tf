output "public_subnet_id" {
  value = module.public_subnet.public_subnet_id
}

output "aws_internet_gateway_id" {
  value = module.public_subnet.aws_internet_gateway
}

output "vpc_id" {
  value = aws_vpc.test.id
}