variable "project_name" {
  type        = string
  description = "GCP project name"
  default     = "deft-tube-425620-g8"
}
variable "region" {
  type        = string
  description = "GCP region - use europe west"
  default     = "europe-west"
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
  default = "AppUsage"
}
variable "iam_svc_runaccont_name" {
  type    = string
  default = "cloudrun-account-svc"
}
variable "registry_id" {
  type    = string
  default = "registry-container"
}
variable "registry_format" {
  type    = string
  default = "DOCKER"
}