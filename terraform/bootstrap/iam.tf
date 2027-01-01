resource "google_service_account" "github_actions" {
  account_id   = var.iam_svc_name
  display_name = var.iam_svc_display_name
}
resource "google_iam_workload_identity_pool" "github_identity_pool" {
  workload_identity_pool_id = var.iam_pool_id
}
resource "google_iam_workload_identity_pool_provider" "github" {
  # checkov:skip=CKV_GCP_125: Lab only
  workload_identity_pool_id          = google_iam_workload_identity_pool.github_identity_pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-prvdr"
  display_name                       = "Github"
  description                        = "GitHub Actions identity pool provider for automated test"
  disabled                           = false
  attribute_condition                = <<EOT
    assertion.repository_owner_id == "8550721" &&
    attribute.repository == "archeon1004/wsb-cloudproject"  &&
    assertion.ref == "refs/heads/main" &&
    assertion.ref_type == "branch"
EOT
  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.actor"      = "assertion.actor"
    "attribute.aud"        = "assertion.aud"
    "attribute.repository" = "assertion.repository"
  }
  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}
resource "google_service_account_iam_member" "github_wif" {
  service_account_id = google_service_account.github_actions.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github_identity_pool.name}/attribute.repository/archeon1004/wsb-cloudproject"
}
resource "google_storage_bucket_iam_member" "github_state" {
  bucket = google_storage_bucket.terraform_state.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.github_actions.email}"
}
resource "google_project_iam_member" "github_permissions" {
  for_each = local.github_project_roles

  project = var.project_name
  role    = each.value
  member  = "serviceAccount:${google_service_account.github_actions.email}"
}
locals {
  github_project_roles = toset([
    "roles/run.developer",
    "roles/artifactregistry.admin",
    "roles/serviceusage.serviceUsageAdmin",
    "roles/iam.serviceAccountAdmin",
    #"roles/resourcemanager.projectIamAdmin",
    #"roles/iam.serviceAccountUser",
    "roles/storage.admin",
  ])
}
resource "google_project_iam_member" "github_limited_iam_admin" {
  project = var.project_name
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = "serviceAccount:${google_service_account.github_actions.email}"

  condition {
    title       = "LimitedApplicationIAM"
    description = "Allow GitHub to manage application-specific roles"

    expression = <<-EOT
      api.getAttribute(
        'iam.googleapis.com/modifiedGrantsByRole', []
      ).hasOnly([
        'roles/speech.client',
        'roles/recaptchaenterprise.agent'
      ])
    EOT
  }
}