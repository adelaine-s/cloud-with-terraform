terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  # Optional: store state remotely instead of locally.
  # backend "gcs" {
  #   bucket = "your-terraform-state-bucket"
  #   prefix = "gke-cluster"
  # }
}

provider "google" {
  credentials = file(var.gcp_svc_key)
  project = var.project_id
  region  = var.region
  zone    = var.zone
}
