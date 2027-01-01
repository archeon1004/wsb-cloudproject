output "Recordings_Storage" {
  description = "Name of the File storage bucket"
  value       = google_storage_bucket.recording_storage.name
}
output "Repository_ID" {
  description = "ID of the repository"
  value       = google_artifact_registry_repository.gcp_container_registry.id
}
output "Registry_uri" {
  value = google_artifact_registry_repository.gcp_container_registry.registry_uri
}
output "cloud_run_url" {
  description = "URL of the language detection API"
  value       = one(google_cloud_run_v2_service.cloud_run[*].uri)
}