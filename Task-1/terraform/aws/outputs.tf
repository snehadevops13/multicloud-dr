output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "app_machine_public_ip" {
  description = "App Machine public IP — use this for Route 53 primary record"
  value       = module.ec2.app_machine_public_ip
}

output "tools_machine_public_ip" {
  description = "Tools Machine public IP"
  value       = module.ec2.tools_machine_public_ip
}

output "key_pair_name" {
  description = "EC2 key pair name"
  value       = module.security.key_pair_name
}

output "private_key_path" {
  description = "Path to generated PEM key (chmod 600 before use)"
  value       = module.security.private_key_path
}

output "security_group_id" {
  value = module.security.security_group_id
}
