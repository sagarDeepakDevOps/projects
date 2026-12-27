output "public_subnet_id" {
  value = aws_subnet.main.id
}

output "aws_internet_gateway" {
  value = aws_internet_gateway.gw.id
}