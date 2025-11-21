project_name  = "iac-stack"
environment   = "dev"
aws_region    = "us-east-1"
vpc_cidr      = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.101.0/24", "10.0.102.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]

# Frontend (optional custom domain)
# frontend_domain_name        = "app.example.com"
# frontend_acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/..."

# Backend service (.NET container) — enable once image is available
backend_container_image  = null
backend_container_port   = 8080
backend_desired_count    = 2
backend_cpu              = 512
backend_memory           = 1024
enable_backend_service   = false
