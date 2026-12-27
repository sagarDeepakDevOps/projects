variable "cidr_block" {
  type      = string
  default   = "10.16.0.0/16"
  sensitive = true
}

variable "vpc_name" {
  type      = string
  sensitive = true

}

variable "public_subnet_name" {
  type      = string
  sensitive = true
}

variable "public_subnet_cidr" {
  type = string
}

variable "project_key" {
  type = string
}

variable "instances" {
  description = "EC2 instances keyed by their Name tag. An empty map creates no instances."
  type = map(object({
    ami = object({
      owner        = string
      name         = string
      architecture = string
      most_recent  = bool
    })
    instance_type = string
    tags          = map(string)
  }))
  default = {}
}

variable "sg_name" {
  type = string
}

variable "k8s_admin_ipv4" {
  description = "Public IPv4 address of the local kubectl client, without a CIDR suffix."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask("${var.k8s_admin_ipv4}/32"))
    error_message = "Enter one IPv4 address without a CIDR suffix. The API rule adds /32."
  }
}