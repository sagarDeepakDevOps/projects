data "aws_ami" "ubuntu" {
  for_each = var.instances

  owners      = [each.value.ami.owner]
  most_recent = each.value.ami.most_recent

  filter {
    name   = "name"
    values = [each.value.ami.name]
  }

  filter {
    name   = "architecture"
    values = [each.value.ami.architecture]
  }
}