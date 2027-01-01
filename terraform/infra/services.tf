resource "google_project_service" "required_services" {
  for_each           = local.application_apis
  project            = var.project_name
  service            = each.value
  disable_on_destroy = false
}
locals {
  application_apis = toset(["run.googleapis.com", "artifactregistry.googleapis.com", "speech.googleapis.com", "storage.googleapis.com", "recaptchaenterprise.googleapis.com", "logging.googleapis.com", "monitoring.googleapis.com"])
}