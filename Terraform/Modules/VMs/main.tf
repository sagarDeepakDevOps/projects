module "key" {
  source      = "./key"
  project_key = var.project_key
}

resource "aws_instance" "example" {
  for_each = var.instances

  ami           = data.aws_ami.ubuntu[each.key].id
  instance_type = each.value.instance_type
  key_name      = module.key.key_name

  associate_public_ip_address = true

  subnet_id = var.public_subnet_id
  vpc_security_group_ids = concat(
    [var.sg_id],
    lookup(var.k8s_sg_ids, lookup(each.value.tags, "KubernetesRole", ""), [])
  )
  tags = merge(each.value.tags, { Name = each.key })
}