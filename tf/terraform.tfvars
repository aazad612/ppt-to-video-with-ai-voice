# Example values – adjust as needed
project_id = "youtube-org-demo"
region     = "us-central1"

# Uncomment and override if you want a non-default Firestore location
firestore_location = "us-central1"
enable_services = [
    # Core project / IAM / billing
    "cloudresourcemanager.googleapis.com",
    "serviceusage.googleapis.com",
    "iam.googleapis.com",

    # Logging / Monitoring
    "logging.googleapis.com",
    "monitoring.googleapis.com",

    # Storage
    "storage.googleapis.com",

    # Cloud Run + networking
    "run.googleapis.com",
    "compute.googleapis.com",
    "servicenetworking.googleapis.com",

    # Build & Artifact
    "cloudbuild.googleapis.com",
    "artifactregistry.googleapis.com",

    # Messaging / Async
    "pubsub.googleapis.com",
    "cloudtasks.googleapis.com",

    # Data / Firestore
    "firestore.googleapis.com"
  ]



service_account_roles = [
  # Cloud Run invoke
  "roles/run.invoker",

  # GCS object read/write
  "roles/storage.objectAdmin",

  # Logging + monitoring (required)
  "roles/logging.logWriter",
  "roles/monitoring.metricWriter",

  # Firestore minimal read/write
  "roles/datastore.user",

  # Cloud Tasks enqueue
  "roles/cloudtasks.enqueuer",
]


