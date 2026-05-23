output "security_group_id" {
  value = aws_security_group.app_sg.id
}

output "key_pair_name" {
  value = aws_key_pair.ec2_key.key_name
}

output "private_key_path" {
  value = local_file.private_key.filename
}
