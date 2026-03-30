# creare a security group from local
resource "aws_security_group" "admin_management" {
  for_each = var.admin_security_groups

  name = each.key
  description = each.value.sg_description
  vpc_id = aws_vpc.prod_vpc.id

  dynamic "ingress" {
    for_each = each.value.rules
    content {
      description = ingress.value.description
      from_port = ingress.value.from_port
      to_port = ingress.value.to_port
      protocol = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }
  tags = { Name = each.key}
}