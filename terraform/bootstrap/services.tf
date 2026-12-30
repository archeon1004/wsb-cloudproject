resource "google_project_service" "iam_credentials" {
  project            = var.project_name
  service            = "iamcredentials.googleapis.com"
  disable_on_destroy = true
}