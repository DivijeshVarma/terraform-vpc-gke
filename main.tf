resource "google_project_service" "enabled_services" {
  for_each           = toset(var.gcp_service_list)
  project            = var.project_id
  service            = each.key
  disable_on_destroy = false
}

# Call the VPC module
module "vpc" {
  source = "./modules/vpc"

  project_id          = var.project_id
  vpc_name            = var.vpc_name
  region              = var.region
  private_subnet_cidr = "10.0.2.0/24"
  pods_cidr           = "10.1.0.0/16"
  services_cidr       = "10.2.0.0/16"

  depends_on = [google_project_service.enabled_services]
}

/*
resource "random_id" "default" {
  byte_length = 8
}

resource "google_storage_bucket" "default" {
  name     = "${random_id.default.hex}-terraform-remote-backend"
  location = var.region

  force_destroy               = false
  public_access_prevention    = "enforced"
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}
# [END storage_bucket_tf_with_versioning_pap_uap_no_destroy]

# [START storage_remote_backend_local_file]
resource "local_file" "default" {
  file_permission = "0644"
  filename        = "${path.module}/backend.tf"

  # You can store the template in a file and use the templatefile function for
  # more modularity, if you prefer, instead of storing the template inline as
  # we do here.
  content = <<-EOT
  terraform {
    backend "gcs" {
      bucket = "${google_storage_bucket.default.name}"
      prefix = "terraform/state"
    }
  }
  EOT
}
*/

# GKE Module
module "gke" {
  source = "./modules/gke"

  project_id      = var.project_id
  cluster_name    = "${var.vpc_name}-gke-cluster"
  region          = var.region
  network_name    = module.vpc.vpc_name
  subnetwork_name = module.vpc.private_subnet_name

  # Secondary ranges for pods and services
  pods_secondary_range_name     = "pods"
  services_secondary_range_name = "services"

  # Private cluster configuration
  enable_private_nodes    = true
  enable_private_endpoint = false # Set to true for fully private cluster
  master_ipv4_cidr_block  = "172.16.0.0/28"

  # Master authorized networks (who can access control plane)
  master_authorized_networks = [
    {
      cidr_block   = "0.0.0.0/0"
      display_name = "All networks"
    }
  ]

  # Node pool configuration
  node_count     = var.gke_num_nodes
  min_node_count = 1
  max_node_count = 5
  machine_type   = var.gke_machine_type
  disk_size_gb   = 50
  disk_type      = "pd-standard"
  preemptible    = var.gke_preemptible

  # Node labels and tags
  node_labels = {
    environment = var.environment
    managed-by  = "terraform"
  }

  node_tags = ["gke-node", "${var.vpc_name}-gke"]

  # Cluster configuration
  release_channel            = "REGULAR"
  maintenance_start_time     = "03:00"
  http_load_balancing        = true
  horizontal_pod_autoscaling = true
  network_policy             = false

  # Cluster labels
  cluster_resource_labels = {
    environment = var.environment
    managed-by  = "terraform"
  }

  # Node management
  auto_repair     = true
  auto_upgrade    = true
  max_surge       = 1
  max_unavailable = 0

  # Service account roles
  service_account_roles = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/monitoring.viewer",
    "roles/stackdriver.resourceMetadata.writer"
  ]

  depends_on = [module.vpc, google_project_service.enabled_services]
}
