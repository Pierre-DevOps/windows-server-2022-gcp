variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "pierre-windows-server-gcp"
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "europe-west1"
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "europe-west1-b"
}

variable "instance_name" {
  description = "Name of the Windows Server instance"
  type        = string
  default     = "windows-server-2022"
}

variable "machine_type" {
  description = "Machine type for the instance"
  type        = string
  default     = "e2-medium"
}

variable "allowed_rdp_ips" {
  description = "List of IPs allowed to RDP"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
