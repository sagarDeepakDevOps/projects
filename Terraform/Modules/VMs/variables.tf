variable "project_key" {
  type = string
}

variable "instances" {
  description = "EC2 instances keyed by their Name tag."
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
}

variable "sg_id" {
  type = string
}

variable "k8s_sg_ids" {
  description = "Additional security group IDs keyed by the KubernetesRole tag."
  type        = map(list(string))
}

variable "public_subnet_id" {
  type = string
}