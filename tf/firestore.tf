/*
  firestore.tf

  Firestore Native database for storing users, jobs, usage, etc.

  NOTE:
  - Firestore database is global per project.
  - This will create the default database if it does not exist.
  - If you already have Firestore enabled, you may need to import it.
*/

# resource "google_firestore_database" "default" {
#   project     = var.project_id
#   name        = "(default)"
#   location_id = var.firestore_location

#   type                        = "FIRESTORE_NATIVE"
#   concurrency_mode            = "OPTIMISTIC"
#   app_engine_integration_mode = "DISABLED"

#   # Safer in shared envs: do not delete the DB on terraform destroy
#   deletion_policy = "ABANDON"
# }
