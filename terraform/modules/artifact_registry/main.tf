resource "google_artifact_registry_repository" "airflow" {
  location      = var.region
  repository_id = "airflow"
  format        = "DOCKER"
}
