resource "aws_security_group" "this" {
  name        = var.sg_name
  description = "SG for terra project"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Jenkins web access"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "ICMP echo requests"
    from_port   = 8
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = var.sg_name
  }
}

resource "aws_security_group" "k8s_nodes" {
  name        = "${var.sg_name}-k8s-nodes"
  description = "Kubernetes control plane and worker nodes"
  vpc_id      = var.vpc_id
}

resource "aws_security_group" "k8s_control_plane" {
  name        = "${var.sg_name}-k8s-control-plane"
  description = "Kubernetes control plane only"
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "k8s_api_admin" {
  security_group_id = aws_security_group.k8s_control_plane.id
  description       = "Kubernetes API from the local kubectl client"
  cidr_ipv4         = "${var.k8s_admin_ipv4}/32"
  ip_protocol       = "tcp"
  from_port         = 6443
  to_port           = 6443
}

resource "aws_vpc_security_group_ingress_rule" "k8s_api_nodes" {
  security_group_id            = aws_security_group.k8s_control_plane.id
  referenced_security_group_id = aws_security_group.k8s_nodes.id
  description                  = "Kubernetes API from cluster nodes"
  ip_protocol                  = "tcp"
  from_port                    = 6443
  to_port                      = 6443
}

resource "aws_vpc_security_group_ingress_rule" "control_plane_internal" {
  for_each = {
    "etcd client and peer" = [2379, 2380]
    "Controller manager"   = [10257, 10257]
    "Scheduler"            = [10259, 10259]
  }

  security_group_id            = aws_security_group.k8s_control_plane.id
  referenced_security_group_id = aws_security_group.k8s_control_plane.id
  description                  = each.key
  ip_protocol                  = "tcp"
  from_port                    = each.value[0]
  to_port                      = each.value[1]
}

resource "aws_vpc_security_group_ingress_rule" "control_plane_to_nodes" {
  for_each = {
    "Kubelet API"              = 10250
    "Kube-proxy health checks" = 10256
  }

  security_group_id            = aws_security_group.k8s_nodes.id
  referenced_security_group_id = aws_security_group.k8s_control_plane.id
  description                  = each.key
  ip_protocol                  = "tcp"
  from_port                    = each.value
  to_port                      = each.value
}

resource "aws_vpc_security_group_ingress_rule" "node_internal" {
  for_each = {
    "Calico BGP"      = { protocol = "tcp", from_port = 179, to_port = 179 }
    "Calico IP-in-IP" = { protocol = "4", from_port = null, to_port = null }
    "NodePort TCP"    = { protocol = "tcp", from_port = 30000, to_port = 32767 }
    "NodePort UDP"    = { protocol = "udp", from_port = 30000, to_port = 32767 }
  }

  security_group_id            = aws_security_group.k8s_nodes.id
  referenced_security_group_id = aws_security_group.k8s_nodes.id
  description                  = each.key
  ip_protocol                  = each.value.protocol
  from_port                    = each.value.from_port
  to_port                      = each.value.to_port
}
