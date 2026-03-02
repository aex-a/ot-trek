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
