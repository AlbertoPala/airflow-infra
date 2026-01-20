terraform {
  backend "gcs" {
    bucket  = "tf-state-airflow-dev"
    prefix = "infra"
  }
}
