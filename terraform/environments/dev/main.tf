module "network" {
  source = "../../modules/network"
  env    = var.env
  region = var.region
  cidr   = "10.10.0.0/16"
}

module "gke" {
  source        = "../../modules/gke"
  env           = var.env
  project_id    = var.project_id
  region        = var.region
  network       = module.network.vpc_id
  subnetwork    = module.network.subnet_id
  node_count    = 1
  machine_type  = "e2-medium"
}

module "gcs" {
  source     = "../../modules/gcs"
  project_id = var.project_id
  region     = var.region
}

module "artifact_registry" {
  source = "../../modules/artifact_registry"
  region = var.region
}

module "iam" {
  source     = "../../modules/iam"
  project_id = var.project_id
}
