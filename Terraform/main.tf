module "vpc" {
  source             = "./Modules/VPC"
  cidr_block         = var.cidr_block
  vpc_name           = var.vpc_name
  public_subnet_name = var.public_subnet_name
  public_subnet_cidr = var.public_subnet_cidr
}

module "sg" {
  source         = "./Modules/sg"
  sg_name        = var.sg_name
  vpc_id         = module.vpc.vpc_id
  k8s_admin_ipv4 = var.k8s_admin_ipv4
}


module "vm" {
  source           = "./Modules/VMs"
  project_key      = var.project_key
  instances        = var.instances
  sg_id            = module.sg.sg_id
  k8s_sg_ids       = module.sg.k8s_sg_ids
  public_subnet_id = module.vpc.public_subnet_id

  depends_on = [module.sg, module.vpc]
}

