resource "google_cloud_run_v2_service" "cloud_run" {
  name     = var.cloud_run_name
  location = var.region
  labels = local.common_labels
  count = var.deploy_cloud_run ? 1 : 0
  template {
    # Runtime service account

    # Request timeout

    scaling {
      # Minimum and maximum instances
    }

    containers {
      image = "${google_artifact_registry_repository.gcp_container_registry.registry_uri}/lang-app:${var.image_ver}"

      # Container port
      ports {
        container_port = 8000
      }
      # CPU and memory limits
    }
  }

  depends_on = [
    google_project_service.required_services["run.googleapis.com"]
  ]
}