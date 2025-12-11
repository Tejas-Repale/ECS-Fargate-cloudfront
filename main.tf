module "vpc" {
  source      = "./modules/vpc"
  vpc_cidr    = var.vpc_cidr
  public_subnets = var.public_subnets
}

module "iam" {
  source                     = "./modules/iam"
  task_execution_role_name   = var.task_execution_role_name
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  alb_name          = var.alb_name
  listener_port     = var.alb_listener_port
  health_check_path = var.health_check_path
  ingress_cidrs     = var.alb_ingress_cidrs
}

module "ecs" {
  source = "./modules/ecs"

  cluster_name        = var.ecs_cluster_name
  task_cpu            = var.task_cpu
  task_memory         = var.task_memory
  container_image     = var.container_image
  container_port      = var.container_port
  desired_count       = var.desired_count

  subnet_ids          = module.vpc.public_subnet_ids
  assign_public_ip    = true

  execution_role_arn  = module.iam.task_execution_role_arn

  vpc_id              = module.vpc.vpc_id
  alb_target_group_arn = module.alb.target_group_arn
  alb_sg_id           = module.alb.alb_sg_id
}

module "cloudfront" {
  source = "./modules/cloudfront"

  origin_domain_name       = module.alb.alb_dns_name
  origin_protocol_policy   = "http-only"   # or "https-only" if ALB has HTTPS listener
  aliases                  = var.cloudfront_aliases    # optional custom domains
  acm_certificate_arn      = var.cloudfront_acm_arn    # optional; must be in us-east-1
  default_root_object      = var.cloudfront_default_root_object
  price_class              = var.cloudfront_price_class
  enabled                  = true
}
