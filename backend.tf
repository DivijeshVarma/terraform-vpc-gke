terraform {
  backend "gcs" {
    bucket = "devops-pr-terraform-state"
    prefix = "terraform/state"
  }
}