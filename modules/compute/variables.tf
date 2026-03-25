variable "zone" {
  type        = string
  description = "The GCP zone to deploy the VM in (e.g., us-west4-a)"
}

variable "vpc_id" {
  type        = string
  description = "The ID of the VPC network to attach the VM to"
}

variable "subnet_id" {
  type        = string
  description = "The ID of the subnet to attach the VM to"
}
