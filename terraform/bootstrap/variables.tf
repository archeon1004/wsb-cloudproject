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
variable "storage_name" {
  type    = string
  default = "deft-tube-425620-g8-gcp-tfstate-storage"
}
variable "storage_location" {
  type    = string
  default = "EUROPE-WEST1"
}
variable "label_env" {
  type    = string
  default = "dev"
}
variable "label_managed_by" {
  type    = string
  default = "by-terraform"
}
variable "label_purpose" {
  type    = string
  default = "tf-state"
}
variable "iam_svc_name" {
  type    = string
  default = "github-action-svc"
}
variable "iam_svc_display_name" {
  type    = string
  default = "Github Action Terraform Account"
}
variable "iam_pool_id" {
  type    = string
  default = "gh-actions-pool"
}
variable "iam_gh_owner_id" {
  type    = string
  default = "8550721"
}