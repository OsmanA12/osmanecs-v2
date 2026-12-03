# Networking Module

module "networking" {
  source = "./modules/networking"
}

# Security Module

module "security" {
  source = "./modules/security"

  vpc_id = module.networking.vpc_id
}

# VPC Endpoints Module

module "vpc_endpoints" {
  source = "./modules/vpc-endpoints"

  aws_region              = "eu-west-2"
  vpc_id                  = module.networking.vpc_id
  private_subnet_ids      = module.networking.private_subnet_ids
  security_group_ids      = [module.security.endpoint_sg_id]
  private_route_table_ids = [module.networking.private_route_table_id]
}

# RDS Module

module "rds" {
  source = "./modules/rds"

  private_subnet_ids = module.networking.private_subnet_ids
  security_group_ids = [module.security.rds_sg_id]
}

# Redis Module

module "redis" {
  source = "./modules/redis"

  private_subnet_ids = module.networking.private_subnet_ids
  security_group_ids = [module.security.redis_sg_id]
}

# SQS Module

module "sqs" {
  source = "./modules/sqs"
}

# IAM Module

module "iam" {
  source = "./modules/iam"

  db_secret_arn = module.rds.db_secret_arn
  sqs_queue_arn = module.sqs.queue_arn
}

# DNS Module

module "dns" {
  source = "./modules/dns"

  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id
}

# ALB Module

module "alb" {
  source = "./modules/alb"

  vpc_id             = module.networking.vpc_id
  subnet_ids         = module.networking.public_subnet_ids
  security_group_ids = [module.security.alb_sg_id]
  certificate_arn    = module.dns.certificate_arn
}

# CloudWatch Module

module "cloudwatch" {
  source = "./modules/cloudwatch"

  alb_arn_suffix                = module.alb.alb_arn_suffix
  api_blue_tg_arn_suffix        = module.alb.api_blue_tg_arn_suffix
  api_green_tg_arn_suffix       = module.alb.api_green_tg_arn_suffix
  dashboard_blue_tg_arn_suffix  = module.alb.dashboard_blue_tg_arn_suffix
  dashboard_green_tg_arn_suffix = module.alb.dashboard_green_tg_arn_suffix
}

# ECS Module

module "ecs" {
  source = "./modules/ecs"

  private_subnet_ids          = module.networking.private_subnet_ids
  security_group_ids          = [module.security.ecs_sg_id]
  execution_role_arn          = module.iam.execution_role_arn
  api_task_role_arn           = module.iam.api_task_role_arn
  worker_task_role_arn        = module.iam.worker_task_role_arn
  ecs_deployment_role_arn     = module.iam.ecs_deployment_role_arn
  db_host                     = module.rds.db_host
  db_port                     = module.rds.db_port
  db_name                     = module.rds.db_name
  db_secret_arn               = module.rds.db_secret_arn
  redis_url                   = module.redis.redis_url
  sqs_queue_url               = module.sqs.queue_url
  api_log_group_name          = module.cloudwatch.api_log_group_name
  worker_log_group_name       = module.cloudwatch.worker_log_group_name
  dashboard_log_group_name    = module.cloudwatch.dashboard_log_group_name
  api_blue_tg_arn             = module.alb.api_blue_tg_arn
  api_green_tg_arn            = module.alb.api_green_tg_arn
  dashboard_blue_tg_arn       = module.alb.dashboard_blue_tg_arn
  dashboard_green_tg_arn      = module.alb.dashboard_green_tg_arn
  api_listener_rule_arn       = module.alb.api_listener_rule_arn
  dashboard_listener_rule_arn = module.alb.dashboard_listener_rule_arn

  api_alarm_names = [
    module.cloudwatch.api_blue_alarm_name,
    module.cloudwatch.api_green_alarm_name
  ]

  dashboard_alarm_names = [
    module.cloudwatch.dashboard_blue_alarm_name,
    module.cloudwatch.dashboard_green_alarm_name
  ]

  depends_on = [
    module.iam,
    module.vpc_endpoints,
    module.security,
    module.alb
  ]
}

# WAF Module

module "waf" {
  source = "./modules/waf"

  alb_arn = module.alb.alb_arn
}