output "vpc_subnetid" {
  description = "Unique identifier for VPC subnet 0"
  value       = google_compute_subnetwork.vpc_subnet.id
}
