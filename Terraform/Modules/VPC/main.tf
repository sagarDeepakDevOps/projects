resource "aws_vpc" "test" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"

  tags = {
    Name = var.vpc_name
  }
}


module "public_subnet" {
  source             = "./Subnets/Public"
  public_subnet_name = var.public_subnet_name
  public_subnet_cidr = var.public_subnet_cidr
  vpc_id             = aws_vpc.test.id
}