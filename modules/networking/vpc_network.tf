# vpc network
# vpc
resource "google_compute_network" "vpc_net" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  mtu                     = 1460
}

# vpc network subnet

resource "google_compute_subnetwork" "vpc_subnet" {
  name          = var.vpc_subnet_name
  ip_cidr_range = var.vpc_cidr_range
  region        = var.region
  network       = google_compute_network.vpc_net.id
}

# firewall rule
resource "google_compute_firewall" "vpc_netrule" {
  name    = var.vpc_rule_allow_ssh
  network = google_compute_network.vpc_net.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = var.vpc_source_range
  target_tags   = ["ssh-enabled"]
}

moved {
  from = google_compute_network.vpc_network
  to   = google_compute_network.vpc_net
}

moved {
  from = google_compute_subnetwork.subnet_west4
  to   = google_compute_subnetwork.vpc_subnet
}

moved {
  from = google_compute_firewall.ssh_policy
  to   = google_compute_firewall.vpc_netrule
}
