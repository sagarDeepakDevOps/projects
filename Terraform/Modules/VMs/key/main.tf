# RSA key of size 4096 bits

resource "tls_private_key" "test" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = tls_private_key.test.public_key_openssh

  tags = {
    Name = var.project_key
  }
}


resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.test.private_key_pem
  filename        = pathexpand("~/keys/${var.project_key}.pem")
  file_permission = "0400"
}



