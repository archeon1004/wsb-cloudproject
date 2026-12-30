terraform {
  backend "gcs" {
     bucket = "deft-tube-425620-g8-gcp-tfstate-storage"
     prefix = "infra/dev"
  }
}