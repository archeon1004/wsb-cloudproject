output "bucketname" {
  description = "Name of the Terraform state bucket"
  value       = google_storage_bucket.terraform_state.name
}
output "gh_service_account_email" {
  value = google_service_account.github_actions.email
}
output "workload_identity_provider" {
  value = google_iam_workload_identity_pool_provider.github.name
}