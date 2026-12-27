cidr_block         = "10.16.0.0/16"
vpc_name           = "terra-dev-vpc"
public_subnet_name = "terra-dev-public-subnet"
public_subnet_cidr = "10.16.1.0/24"
project_key        = "terra_project"
sg_name            = "terra-dev-sg"

# Supply k8s_admin_ipv4 at plan time via TF_VAR_k8s_admin_ipv4 (one public IP, no /32).
instances = {
  # jenkins = {
  #   ami = {
  #     owner        = "099720109477"
  #     name         = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
  #     architecture = "x86_64"
  #     most_recent  = true
  #   }
  #   instance_type = "t8i.small"
  #   tags = {
  #     Role = "jenkins"
  #     Env  = "dev"
  #   }
  # }

  Master01 = {
    ami = {
      owner        = "099720109477"
      name         = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
      architecture = "x86_64"
      most_recent  = true
    }
    instance_type = "t8i.small"
    tags = {
      Role           = "k8s"
      KubernetesRole = "control-plane"
      Env            = "dev"
    }
  }

  worker01 = {
    ami = {
      owner        = "099720109477"
      name         = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
      architecture = "x86_64"
      most_recent  = true
    }
    instance_type = "t8i.small"
    tags = {
      Role           = "k8s"
      KubernetesRole = "worker"
      Env            = "dev"
    }
  }
}
