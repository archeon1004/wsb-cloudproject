resource "google_service_account" "lang_detect_api_svc" {
  account_id   = var.iam_lang_app_svc_name
  display_name = var.iam_lang_app_svc_display_name
}
resource "google_project_iam_member" "lang_detect_api_permissions" {
  for_each = local.runtime_roles

  project = var.project_name
  role    = each.value
  member  = "serviceAccount:${google_service_account.lang_detect_api_svc.email}"
}
locals {
  runtime_roles = toset([
    "roles/speech.client",
    #"roles/storage.objectUser",
  ])
}
resource "google_service_account_iam_member" "github_act_as_runtime" {
  service_account_id = google_service_account.lang_detect_api_svc.name
  role               = "roles/iam.serviceAccountUser"
  member             = "serviceAccount:${var.github_sa_email}"
}
resource "google_storage_bucket_iam_member" "recordings_storage" {
  bucket = google_storage_bucket.recording_storage.name
  role   = "roles/storage.objectUser"
  member = "serviceAccount:${google_service_account.lang_detect_api_svc.email}"
}