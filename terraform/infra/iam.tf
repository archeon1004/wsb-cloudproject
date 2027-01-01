resource "google_service_account" "lang-detect-api-svc" {
    account_id   = var.iam_lang_app_svc_name
    display_name = var.iam_lang_app_svc_display_name
}