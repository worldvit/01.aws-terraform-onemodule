output "web_public_ip_1" {
  value = aws_instance.web[*].public_ip
}

output "db_private_ip_2" {
  value = aws_instance.database[*].private_ip
}

output "web_sg_id" {
  value = aws_security_group.admin_management["admin_web"].id
}