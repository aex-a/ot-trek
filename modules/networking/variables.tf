variable "region" {
  description = "target region"
  type        = string
}

variable "vpc_name" {
  type        = string
  description = "VPC name"
}

variable "vpc_subnet_name" {
  type        = string
  description = "Subnet name for subnet"
}

variable "vpc_source_range" {
  type        = list(string)
  description = "Source ip or range"
}

variable "vpc_cidr_range" {
  type        = string
  description = "CIDR range"
}

variable "vpc_rule_allow_ssh" {
  type        = string
  description = "Firewall rule to allow ssh on port 22"
}
