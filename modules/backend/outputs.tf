output "cluster_name" {
  value       = aws_ecs_cluster.this.name
  description = "ECS cluster name."
}

output "ecr_repository_url" {
  value       = aws_ecr_repository.api.repository_url
  description = "ECR repository URL for pushing images."
}

output "service_url" {
  value       = length(aws_lb.api) > 0 ? aws_lb.api[0].dns_name : null
  description = "ALB DNS name for the backend service, if created."
}
