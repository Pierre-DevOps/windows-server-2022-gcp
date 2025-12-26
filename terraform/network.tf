resource "google_compute_network" "vpc_network" {
  name                    = "windows-server-vpc"
  auto_create_subnetworks = false
  description             = "VPC for Windows Server 2022"
}

resource "google_compute_subnetwork" "subnet" {
  name          = "windows-server-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc_network.id
  description   = "Subnet for Windows Server 2022"
}

resource "google_compute_firewall" "allow_rdp" {
  name    = "allow-rdp"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["3389"]
  }

  source_ranges = var.allowed_rdp_ips
  target_tags   = ["windows-server"]
  description   = "Allow RDP access to Windows Server"
}

resource "google_compute_firewall" "allow_icmp" {
  name    = "allow-icmp"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["windows-server"]
  description   = "Allow ICMP (ping) to Windows Server"
}
