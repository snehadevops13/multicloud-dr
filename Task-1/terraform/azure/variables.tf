variable "azure_subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "azure_location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "project_name" {
  type    = string
  default = "multicloud-dr"
}

variable "vnet_cidr" {
  type    = string
  default = "10.1.0.0/16"
}

variable "app_subnet_cidr" {
  type    = string
  default = "10.1.1.0/24"
}

variable "vm_size" {
  type    = string
  default = "Standard_FX2ms_v2"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}
