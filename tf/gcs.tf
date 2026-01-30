/*
  gcs.tf

  GCS bucket for PPT-to-video pipeline assets.

  Name pattern: <project_id>-ppt-to-video
*/

resource "google_storage_bucket" "ppt_to_video" {
  name     = "${var.project_id}-ppt-to-video"
  location = var.region

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age = 90
    }
  }

  labels = {
    app     = "ppt-to-video"
    project = var.project_id
  }
}
