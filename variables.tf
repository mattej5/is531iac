variable "project_name" {
  description = "Base project name used for tagging and naming."
  type        = string
  default     = "iac-stack"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "availability_zones" {
  description = "Availability zones to spread subnets across."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "frontend_domain_name" {
  description = "Optional custom domain for the frontend CloudFront distribution."
  type        = string
  default     = null
}

variable "frontend_acm_certificate_arn" {
  description = "ARN of ACM certificate in us-east-1 for CloudFront. Required if domain is set."
  type        = string
  default     = null
}

variable "backend_container_image" {
  description = "Container image for the backend (.NET) service. Example: 123456789012.dkr.ecr.us-east-1.amazonaws.com/api:latest"
  type        = string
  default     = null
}

variable "backend_container_port" {
  description = "Container port for the backend service."
  type        = number
  default     = 8080
}

variable "backend_desired_count" {
  description = "Number of desired tasks for the backend service."
  type        = number
  default     = 2
}

variable "backend_cpu" {
  description = "CPU units for the Fargate task."
  type        = number
  default     = 512
}

variable "backend_memory" {
  description = "Memory (MiB) for the Fargate task."
  type        = number
  default     = 1024
}

variable "enable_backend_service" {
  description = "Whether to create the backend ECS service and ALB. Keeps infra light until image/customizations are ready."
  type        = bool
  default     = false
}
