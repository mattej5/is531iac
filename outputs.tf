output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.network.private_subnet_ids
}

output "frontend_bucket" {
  description = "S3 bucket for the React frontend."
  value       = module.frontend.bucket
}

output "frontend_distribution_domain" {
  description = "CloudFront distribution domain for the frontend."
  value       = module.frontend.distribution_domain_name
}

output "backend_cluster_name" {
  description = "Name of the ECS cluster for the backend."
  value       = module.backend.cluster_name
}

output "backend_ecr_repository_url" {
  description = "ECR repository URL for backend images."
  value       = module.backend.ecr_repository_url
}

output "backend_service_url" {
  description = "ALB URL for the backend service (if enabled)."
  value       = module.backend.service_url
}
