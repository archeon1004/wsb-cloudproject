terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
  }
}

provider "google" {
  project     = var.project_name
  region      = var.region
  credentials = file("application_default_credentials.json")
}
