output "vpc_subnet_id" {
  description = "Unique identifier for VPC subnet"
  value       = google_compute_subnetwork.vpc_subnet.id
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = google_compute_network.vpc_net.id
}

output "subnet_id" {
  description = "The ID of the subnet"
  value       = google_compute_subnetwork.vpc_subnet.id
}
