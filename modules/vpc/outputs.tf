output "vpc_id" {
  description = "VPC ID"
  value       = google_compute_network.vpc.id
}

output "vpc_name" {
  description = "VPC Name"
  value       = google_compute_network.vpc.name
}

output "vpc_self_link" {
  description = "VPC Self Link"
  value       = google_compute_network.vpc.self_link
}

output "private_subnet_id" {
  description = "Private Subnet ID"
  value       = google_compute_subnetwork.private_subnet.id
}

output "private_subnet_name" {
  description = "Private Subnet Name"
  value       = google_compute_subnetwork.private_subnet.name
}

output "private_subnet_cidr" {
  description = "Private Subnet CIDR"
  value       = google_compute_subnetwork.private_subnet.ip_cidr_range
}

output "nat_gateway_name" {
  description = "Cloud NAT Gateway Name"
  value       = google_compute_router_nat.nat.name
}

output "router_name" {
  description = "Cloud Router Name"
  value       = google_compute_router.router.name
}