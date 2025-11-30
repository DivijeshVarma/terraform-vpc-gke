variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "project_id" {
  type        = string
  description = "The GCP project ID"
}

variable "region" {
  type        = string
  description = "The GCP Region"
}

variable "gcp_service_list" {
  type        = list(string)
  description = "List of GCP APIs to enable"
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "gke_num_nodes" {
  description = "Number of GKE nodes per zone"
  type        = number
}

variable "gke_machine_type" {
  description = "Machine type for GKE nodes"
  type        = string
}

variable "gke_preemptible" {
  description = "Use preemptible nodes (cheaper but can be terminated)"
  type        = bool
}