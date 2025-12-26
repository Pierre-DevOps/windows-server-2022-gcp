output "instance_name" {
  description = "Name of the Windows Server instance"
  value       = google_compute_instance.windows_server.name
}

output "instance_id" {
  description = "ID of the Windows Server instance"
  value       = google_compute_instance.windows_server.id
}

output "public_ip" {
  description = "Public IP address of the Windows Server"
  value       = google_compute_instance.windows_server.network_interface[0].access_config[0].nat_ip
}

output "rdp_connection" {
  description = "Command to get Windows password"
  value       = "gcloud compute reset-windows-password ${var.instance_name} --zone=${var.zone} --user=admin"
}

output "connection_info" {
  description = "Connection information"
  value = {
    ip       = google_compute_instance.windows_server.network_interface[0].access_config[0].nat_ip
    user     = "admin"
    password = "Use: gcloud compute reset-windows-password ${var.instance_name} --zone=${var.zone} --user=admin"
  }
}
