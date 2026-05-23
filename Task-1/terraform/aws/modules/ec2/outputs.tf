output "app_machine_id" {
  value = aws_instance.app_machine.id
}

output "app_machine_public_ip" {
  value = aws_instance.app_machine.public_ip
}

output "app_machine_private_ip" {
  value = aws_instance.app_machine.private_ip
}

output "tools_machine_id" {
  value = aws_instance.tools_machine.id
}

output "tools_machine_public_ip" {
  value = aws_instance.tools_machine.public_ip
}

output "tools_machine_private_ip" {
  value = aws_instance.tools_machine.private_ip
}
