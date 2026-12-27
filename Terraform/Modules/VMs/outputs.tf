output "public_ips" {
  description = "Public IPv4 addresses keyed by VM name."
  value       = { for name, vm in aws_instance.example : name => vm.public_ip }
}