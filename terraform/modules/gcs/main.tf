resource "google_storage_bucket" "logs" {
  name          = "${var.project_id}-airflow-logs"
  location      = var.region
  force_destroy = true

  uniform_bucket_level_access = true
}
