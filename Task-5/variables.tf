variable "aws_app_public_ip" {
  description = "AWS App Machine public IP (from Task-1 Terraform output)"
  type        = string
}

variable "azure_vm_public_ip" {
  description = "Azure VM public IP (from Task-1 Terraform output)"
  type        = string
}
