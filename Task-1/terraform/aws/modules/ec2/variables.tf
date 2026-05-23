variable "project_name" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}

variable "key_pair_name" {
  type = string
}
