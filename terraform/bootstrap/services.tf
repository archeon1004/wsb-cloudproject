resource "google_project_service" "iam_credentials" {
  project            = var.project_name
  service            = "iamcredentials.googleapis.com"
  disable_on_destroy = true
}
resource "google_project_service" "foundation" {
  for_each = toset([
    "iam.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "serviceusage.googleapis.com",
  ])

  project            = var.project_name
  service            = each.value
  disable_on_destroy = false
}