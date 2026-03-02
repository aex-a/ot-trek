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

variable "vpc_0_netname" {
  type = string
}

variable "vpc_0_subnet_0_name" {

}

variable "source_range" {
  type = string
}

variable "vpc_0_cidr_range" {
  type = string
}
