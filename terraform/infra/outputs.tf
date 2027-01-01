output "Recordings_Storage" {
  description = "Name of the File storage bucket"
  value       = google_storage_bucket.file_storage.name
}
output "Repository_ID" {
  description = "ID of the repository"
  value = google_artifact_registry_repository.gcp_container_registry.id
}
output "Registry_uri" {
  value = google_artifact_registry_repository.gcp_container_registry.registry_uri
}