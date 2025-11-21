variable "name" {
  description = "Base name for backend resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC where the service runs."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the load balancer."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnets for ECS tasks."
  type        = list(string)
}

variable "container_image" {
  description = "Container image for the backend."
  type        = string
  default     = null
}

variable "container_port" {
  description = "Container port exposed by the backend."
  type        = number
  default     = 8080
}

variable "desired_count" {
  description = "Desired number of tasks."
  type        = number
  default     = 2
}

variable "cpu" {
  description = "CPU units for the task (e.g., 256, 512, 1024)."
  type        = number
  default     = 512
}

variable "memory" {
  description = "Memory for the task in MiB."
  type        = number
  default     = 1024
}

variable "enable_service" {
  description = "Create the service/ALB resources when true."
  type        = bool
  default     = false
}

variable "region" {
  description = "AWS region for log configuration."
  type        = string
  default     = "us-east-1"
}

variable "tags" {
  description = "Tags applied to resources."
  type        = map(string)
  default     = {}
}
