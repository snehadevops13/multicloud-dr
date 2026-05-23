output "azure_vm_public_ip" {
  description = "Azure VM public IP — use this for Route 53 secondary record"
  value       = azurerm_public_ip.app_pip.ip_address
}

output "azure_vm_private_ip" {
  value = azurerm_network_interface.app_nic.private_ip_address
}

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "azure_private_key_path" {
  value = local_file.azure_private_key.filename
}
