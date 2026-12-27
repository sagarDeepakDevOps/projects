output "sg_id" {
  value = aws_security_group.this.id
}

output "k8s_sg_ids" {
  value = {
    control-plane = [aws_security_group.k8s_nodes.id, aws_security_group.k8s_control_plane.id]
    worker        = [aws_security_group.k8s_nodes.id]
  }
}