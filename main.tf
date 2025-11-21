locals {
  name_prefix = "${var.project_name}-${var.environment}"
  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

module "network" {
  source = "./modules/network"

  name                = local.name_prefix
  cidr_block          = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones  = var.availability_zones
  tags                = local.tags
}

module "frontend" {
  source = "./modules/frontend"

  name                  = "${local.name_prefix}-frontend"
  domain_name           = var.frontend_domain_name
  acm_certificate_arn   = var.frontend_acm_certificate_arn
  tags                  = local.tags
}

module "backend" {
  source = "./modules/backend"

  name                 = "${local.name_prefix}-api"
  vpc_id               = module.network.vpc_id
  public_subnet_ids    = module.network.public_subnet_ids
  private_subnet_ids   = module.network.private_subnet_ids
  container_image      = var.backend_container_image
  container_port       = var.backend_container_port
  desired_count        = var.backend_desired_count
  cpu                  = var.backend_cpu
  memory               = var.backend_memory
  enable_service       = var.enable_backend_service
  region               = var.aws_region
  tags                 = local.tags
}
