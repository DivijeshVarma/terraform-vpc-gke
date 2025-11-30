terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.12.0"
    }
  }
}

provider "google" {
  # Configuration options
  #credentials = file("./sa-key.json")
  project     = var.project_id
  region      = var.region
}
