terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.gcp_region
}

resource "google_compute_instance" "private_vm" {
  name         = var.resource_name
  machine_type = "e2-medium"
  zone         = "${var.gcp_region}-a"

  boot_disk {
    initialize_params {
      # Targeting Rocky Linux 10 family
      image = "projects/rocky-linux-cloud/global/images/family/rocky-linux-10"
    }
  }

  network_interface {
    network = "default"
    # Omitting access_config ensures no external IP is created
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  metadata = {
    enable-oslogin = "TRUE"
  }
}
