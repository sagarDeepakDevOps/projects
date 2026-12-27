output "public_subnet_id" {
  value = module.vpc.public_subnet_id
}

output "aws_internet_gateway" {
  value = module.vpc.aws_internet_gateway_id
}

output "vm_public_ips" {
  description = "Public IPv4 addresses keyed by VM name."
  value       = module.vm.public_ips
}