resource "google_storage_bucket" "file_storage" {
  # checkov:skip=CKV_GCP_62: Initial bucket(bootstrap)
  name                        = var.storage_name
  location                    = var.storage_location
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true       #disables manual ACLs, permissions managed through IAM
  public_access_prevention    = "enforced" #we do not want to expose files externally
  force_destroy               = false      #thats default but just to be aware that destroy does not empties the bucket
  versioning {
    enabled = false
  }
  lifecycle {
    prevent_destroy = true
  }
  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "Delete"
    }
  }
  labels = {
    env        = var.label_env
    managed_by = var.label_managed_by
    purpose    = var.label_purpose
  }
}