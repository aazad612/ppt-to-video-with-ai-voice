output "project_id" {
  description = "GCP project ID"
  value       = var.project_id
}

output "region" {
  description = "Default region for resources"
  value       = var.region
}

output "ppt_to_video_bucket_name" {
  description = "GCS bucket name for PPT-to-video assets"
  value       = google_storage_bucket.ppt_to_video.name
}

