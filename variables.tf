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

variable "vpcnetname" {
  type        = string
  description = "VPC name for VPC 0"
}

variable "vpcsubnetname" {
  type        = string
  description = "Subnet name for subnet 0"
}

variable "vpcsource_range" {
  type        = list(string)
  description = "Source ip or range for VPC 0"
}

variable "vpccidr_range" {
  type        = string
  description = "CIDR range for VPC 0"
}

variable "vpcnetruleallow_ssh" {
  type        = string
  description = "Firewall rule to allow ssh on port 22 for VPC 0"
}
