output "Recordings Storage" {
  description = "Name of the File storage bucket"
  value       = google_storage_bucket.file_storage.name
}