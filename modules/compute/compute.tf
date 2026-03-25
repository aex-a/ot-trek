resource "google_compute_instance" "vm_instance" {
  name         = "ot-trek-vm"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network    = var.vpc_id
    subnetwork = var.subnet_id
    access_config {
      # Ephemeral public IP
    }
  }

  tags = ["ssh-enabled"]

  metadata_startup_script = <<-EOT
       #!/bin/bash
       apt-get update && apt-get install -y git
       cd /opt
       git clone https://github.com/aex-a/tux-utils.git
       cp /opt/tux-utils/services/systemd-units/q-length.service /etc/systemd/system/
       cp /opt/tux-utils/services/q-length.sh /usr/local/bin/
       chmod +x /usr/local/bin/q-length.sh
       # Create the required config file
       echo 'IP="1.1.1.1"' > /etc/q-length.conf
       echo 'THR="50"' >> /etc/q-length.conf
       systemctl daemon-reload
       systemctl enable --now q-length.service
     EOT
}
