variable "project_name" {
  type        = string
  description = "GCP project name"
  default     = "deft-tube-425620-g8"
}
variable "region" {
  type        = string
  description = "GCP region - use europe west"
  default     = "europe-west1"
}
variable "storage_location" {
  type    = string
  default = "EUROPE-WEST1"
}
variable "storage_name" {
  type    = string
  default = "deft-tube-425620-g8-gcp-recordings-storage"
}
variable "label_env" {
  type    = string
  default = "dev"
}
variable "label_managed_by" {
  type    = string
  default = "by-gha-terraform"
}
variable "label_purpose" {
  type    = string
  default = "app-usage"
}
variable "registry_id" {
  type    = string
  default = "registry-container"
}
variable "registry_format" {
  type    = string
  default = "DOCKER"
}
variable "cloud_run_name" {
  type    = string
  default = "deft-tube-425620-g8-cloud-run-instance"
}
variable "image_ver" {
  type    = string
  default = "1.0"
}
variable "iam_lang_app_svc_name" {
  type    = string
  default = "lang-app-runtime"
}
variable "iam_lang_app_svc_display_name" {
  type    = string
  default = "Cloud Run Runtime Service Account"
}
variable "deploy_cloud_run" {
  description = "Whether to provision Cloud Run"
  type        = bool
  default     = false
}
variable "github_sa_email" {
  type        = string
  description = "GitHub Actions deployment service account email"
}