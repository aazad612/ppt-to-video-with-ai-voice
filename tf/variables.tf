variable "project_id" {
  description = "ID of the existing GCP project where resources will be created"
  type        = string
}

variable "region" {
  description = "Default region to use for regional resources (e.g. Cloud Run, buckets)"
  type        = string
}

variable "firestore_location" {
  description = "Location for Firestore database (e.g. nam5, us-central)"
  type        = string
}

variable "enable_services" {
  description = "List of APIs (services) to enable on the project"
  type        = list(string)
}

variable "service_account_roles" {
  description = "List of IAM roles to bind to the PPT-to-video Service Account"
  type        = list(string)
}
