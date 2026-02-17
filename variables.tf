variable "region" {
  description = "AWS Region"
  type        = string
}

variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "vpc_cidr_netmask" {
  description = "Netmask length for VPC CIDR allocation"
  type        = number
}

variable "public_subnet_count" {
  type = number
}

variable "private_subnet_count" {
  type = number
}

variable "instance_type" {
  type = string
}
