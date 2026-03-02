# vpc network
# vpc_0

resource "google_compute_network" "vpc_network" {
  name                    = var.vpc_0_netname
  auto_create_subnetworks = false
  mtu                     = 1460
}

# vpc network subnet

resource "google_compute_subnetwork" "subnet_west4" {
  name          = var.vpc_0_subnet_0_name
  ip_cidr_range = var.vpc_0_cidr_range
  region        = var.region
  network       = google_compute_network.vpc_network.id
}

# firewall rule
resource "google_compute_firewall" "ssh_policy" {
  name    = "allow-ssh"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = [var.source_range]
  target_tags   = ["ssh-enabled"]
}
