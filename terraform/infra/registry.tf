resource "google_artifact_registry_repository" "gcp_registry" {
  project       = var.project_name
  location      = var.region
  repository_id = var.registry_id
  format        = var.registry_format
  labels = {
    env        = var.label_env
    managed_by = var.label_managed_by
    purpose    = var.label_purpose
  }
}