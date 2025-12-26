resource "google_service_account" "windows_server_sa" {
  account_id   = "windows-server-sa"
  display_name = "Windows Server Service Account"
  description  = "Service Account for Windows Server 2022 instance"
}

resource "google_project_iam_member" "windows_server_logging" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.windows_server_sa.email}"
}

resource "google_project_iam_member" "windows_server_monitoring" {
  project = var.project_id
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.windows_server_sa.email}"
}
