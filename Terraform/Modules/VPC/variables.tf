variable "cidr_block" {
  type    = string
  default = "10.20.0.0/16"
}

variable "vpc_name" {
  type    = string
  default = "terraform-ansible-project"
}

variable "public_subnet_name" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}