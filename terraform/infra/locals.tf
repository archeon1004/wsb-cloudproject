locals {
  common_labels = {
    env        = var.label_env
    managed_by = var.label_managed_by
    purpose    = var.label_purpose
  }
}