variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region_0" {
  description = "target region"
  type        = string
  default     = "us-west4"
}

variable "zone_0" {
  description = "target zone"
  type        = string
  default     = "us-west4-a"
}

variable "vpc_0_netname" {
  type        = string
  description = "VPC name for VPC 0"
}

variable "vpc_0_subnet_0_name" {
  type        = string
  description = "Subnet name for subnet 0"
}

variable "vpc_0_source_range_0" {
  type        = list(string)
  description = "Source ip or range for VPC 0"
}

variable "vpc_0_cidr_range_0" {
  type        = string
  description = "CIDR range for VPC 0"
}

variable "vpc_0_netrule_0_allow_ssh" {
  type        = string
  description = "Firewall rule to allow ssh on port 22 for VPC 0"
}
