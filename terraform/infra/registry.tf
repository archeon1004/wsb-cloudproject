resource "google_artifact_registry_repository" "gcp_container_registry" {
  project       = var.project_name
  location      = var.region
  repository_id = var.registry_id
  format        = var.registry_format
  labels        = local.common_labels
  depends_on    = [google_project_service.required_services]
  cleanup_policies {
    id     = "keep-recent-images"
    action = "KEEP"

    most_recent_versions {
      keep_count = 2
    }
  }
}