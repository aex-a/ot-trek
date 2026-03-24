output "vpc_subnet_id" {
  description = "Unique identifier for VPC subnet"
  value       = google_compute_subnetwork.vpc_subnet.id
}
