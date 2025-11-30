output "vpc_name" {
  description = "VPC Name"
  value       = module.vpc.vpc_name
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "private_subnet_id" {
  description = "Private Subnet ID"
  value       = module.vpc.private_subnet_id
}

output "private_subnet_cidr" {
  description = "Private Subnet CIDR"
  value       = module.vpc.private_subnet_cidr
}

output "nat_gateway_name" {
  description = "Cloud NAT Gateway Name"
  value       = module.vpc.nat_gateway_name
}

output "router_name" {
  description = "Cloud Router Name"
  value       = module.vpc.router_name
}

# GKE Outputs
output "gke_cluster_name" {
  description = "GKE Cluster Name"
  value       = module.gke.cluster_name
}

output "gke_cluster_id" {
  description = "GKE Cluster ID"
  value       = module.gke.cluster_id
}

output "gke_cluster_endpoint" {
  description = "GKE Cluster Endpoint"
  value       = module.gke.cluster_endpoint
  sensitive   = true
}

output "gke_cluster_ca_certificate" {
  description = "GKE Cluster CA Certificate"
  value       = module.gke.cluster_ca_certificate
  sensitive   = true
}

output "gke_cluster_location" {
  description = "GKE Cluster Location"
  value       = module.gke.cluster_location
}

output "gke_node_pool_name" {
  description = "GKE Node Pool Name"
  value       = module.gke.node_pool_name
}

output "gke_service_account_email" {
  description = "GKE Service Account Email"
  value       = module.gke.service_account_email
}

output "configure_kubectl" {
  description = "Command to configure kubectl"
  value       = module.gke.get_credentials_command
}
