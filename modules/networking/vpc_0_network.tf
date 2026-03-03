# vpc network
# vpc_0
resource "google_compute_network" "vpc_net_0" {
  name                    = var.vpc_0_netname
  auto_create_subnetworks = false
  mtu                     = 1460
}

# vpc network subnet

resource "google_compute_subnetwork" "vpc_subnet_0" {
  name          = var.vpc_0_subnet_0_name
  ip_cidr_range = var.vpc_0_cidr_range_0
  region        = var.region_0
  network       = google_compute_network.vpc_net_0.id
}

# firewall rule
resource "google_compute_firewall" "vpc_netrule_0" {
  name    = var.vpc_0_netrule_0_allow-ssh
  network = google_compute_network.vpc_net_0.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = [var.vpc_0_source_range_0]
  target_tags   = ["ssh-enabled"]
}

moved {
  from = google_compute_network.vpc_network
  to   = google_compute_network.vpc_net_0
}

moved {
  from = google_compute_subnetwork.subnet_west4
  to   = google_compute_subnetwork.vpc_subnet_0
}

moved {
  from = google_compute_firewall.ssh_policy
  to   = google_compute_firewall.vpc_netrule_0
}
