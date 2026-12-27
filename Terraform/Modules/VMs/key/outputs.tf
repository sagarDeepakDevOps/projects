output "key_name" {
  description = "EC2 key pair name registered with the generated SSH public key."
  value       = aws_key_pair.deployer.key_name
}
