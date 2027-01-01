resource "google_cloud_run_v2_service" "cloud_run" {
  name                = var.cloud_run_name
  location            = var.region
  labels              = local.common_labels
  ingress             = "INGRESS_TRAFFIC_ALL"
  deletion_protection = false
  #count               = var.deploy_cloud_run ? 1 : 0
  template {
    service_account                  = google_service_account.lang_detect_api_svc.email
    timeout                          = "30s"
    max_instance_request_concurrency = 3
    scaling {
      min_instance_count = 0
      max_instance_count = 1
    }

    containers {
      image = "${google_artifact_registry_repository.gcp_container_registry.registry_uri}/lang-app:${var.image_ver}"
      ports {
        container_port = 8000
      }
      resources {
        cpu_idle = true
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
      }
    }
  }

  depends_on = [
    google_project_service.required_services["run.googleapis.com"],
    google_service_account_iam_member.github_act_as_runtime
  ]
}