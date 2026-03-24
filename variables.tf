variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "target region"
  type        = string
  default     = "us-west4"
}

variable "zone" {
  description = "target zone"
  type        = string
  default     = "us-west4-a"
}

variable "vpc_name" {
  type        = string
  description = "VPC name"
}

variable "vpc_subnet_name" {
  type        = string
  description = "Subnet name"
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
  description = "Firewall rule to allow ssh on port 22 for a VPC"
}
