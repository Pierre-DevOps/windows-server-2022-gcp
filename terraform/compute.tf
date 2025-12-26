resource "google_compute_instance" "windows_server" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["windows-server"]

  boot_disk {
    initialize_params {
      image = data.google_compute_image.windows_server_2022.self_link
      size  = 50
      type  = "pd-standard"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id

    access_config {
      // Ephemeral public IP
    }
  }

  service_account {
    email  = google_service_account.windows_server_sa.email
    scopes = ["cloud-platform"]
  }

  metadata = {
    windows-startup-script-ps1 = <<-EOT
      # Enable RDP
      Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name "fDenyTSConnections" -Value 0
      Enable-NetFirewallRule -DisplayGroup "Remote Desktop"
      
      # Set timezone to Paris
      Set-TimeZone -Id "Romance Standard Time"
    EOT
  }

  labels = {
    environment = "demo"
    os          = "windows-2022"
    managed-by  = "terraform"
  }
}
