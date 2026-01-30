

resource "google_service_account" "ppt_to_video" {
  account_id   = "ppt-to-video-sa"
  display_name = "PPT to Video App Service Account"
  description  = "Restricted service account for PPT-to-Video Cloud Run app"
}

# Apply roles cleanly using for_each — no duplication, no ugly blocks
resource "google_project_iam_member" "ppt_to_video_roles" {
  for_each = toset(var.service_account_roles)

  project = var.project_id
  role    = each.key
  member  = "serviceAccount:${google_service_account.ppt_to_video.email}"
}

output "ppt_to_video_service_account" {
  value = google_service_account.ppt_to_video.email
}


