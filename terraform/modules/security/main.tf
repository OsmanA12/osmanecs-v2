terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# ALB Security Group

resource "aws_security_group" "alb-sg" {
  name        = var.alb_sg_name
  description = var.alb_sg_description
  vpc_id      = var.vpc_id

  tags = {
    Name = var.alb_sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tcp" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = var.public_cidr
  from_port         = var.http_port
  ip_protocol       = var.ip_protocol
  to_port           = var.http_port
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = var.public_cidr
  from_port         = var.https_port
  ip_protocol       = var.ip_protocol
  to_port           = var.https_port
}

resource "aws_vpc_security_group_egress_rule" "alb_to_api" {
  security_group_id            = aws_security_group.alb-sg.id
  referenced_security_group_id = aws_security_group.ecs-sg.id
  from_port                    = var.api_port
  to_port                      = var.api_port
  ip_protocol                  = var.ip_protocol
}

resource "aws_vpc_security_group_egress_rule" "alb_to_dashboard" {
  security_group_id            = aws_security_group.alb-sg.id
  referenced_security_group_id = aws_security_group.ecs-sg.id
  from_port                    = var.dashboard_port
  to_port                      = var.dashboard_port
  ip_protocol                  = var.ip_protocol
}

# ECS Security Group

resource "aws_security_group" "ecs-sg" {
  name        = var.ecs_sg_name
  description = var.ecs_sg_description
  vpc_id      = var.vpc_id

  tags = {
    Name = var.ecs_sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_api" {
  security_group_id            = aws_security_group.ecs-sg.id
  referenced_security_group_id = aws_security_group.alb-sg.id
  from_port                    = var.api_port
  ip_protocol                  = var.ip_protocol
  to_port                      = var.api_port
}

resource "aws_vpc_security_group_ingress_rule" "allow_dashboard" {
  security_group_id            = aws_security_group.ecs-sg.id
  referenced_security_group_id = aws_security_group.alb-sg.id
  from_port                    = var.dashboard_port
  ip_protocol                  = var.ip_protocol
  to_port                      = var.dashboard_port
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_rds" {
  security_group_id            = aws_security_group.ecs-sg.id
  referenced_security_group_id = aws_security_group.rds-sg.id
  from_port                    = var.rds_port
  to_port                      = var.rds_port
  ip_protocol                  = var.ip_protocol
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_redis" {
  security_group_id            = aws_security_group.ecs-sg.id
  referenced_security_group_id = aws_security_group.redis-sg.id
  from_port                    = var.redis_port
  to_port                      = var.redis_port
  ip_protocol                  = var.ip_protocol
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_endpoint" {
  security_group_id            = aws_security_group.ecs-sg.id
  referenced_security_group_id = aws_security_group.endpoint-sg.id
  from_port                    = var.https_port
  to_port                      = var.https_port
  ip_protocol                  = var.ip_protocol
}

# RDS Security Group

resource "aws_security_group" "rds-sg" {
  name        = var.rds_sg_name
  description = var.rds_sg_description
  vpc_id      = var.vpc_id

  tags = {
    Name = var.rds_sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {
  security_group_id            = aws_security_group.rds-sg.id
  referenced_security_group_id = aws_security_group.ecs-sg.id
  from_port                    = var.rds_port
  to_port                      = var.rds_port
  ip_protocol                  = var.ip_protocol
}

# Redis Security Group

resource "aws_security_group" "redis-sg" {
  name        = var.redis_sg_name
  description = var.redis_sg_description
  vpc_id      = var.vpc_id

  tags = {
    Name = var.redis_sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "redis_from_ecs" {
  security_group_id            = aws_security_group.redis-sg.id
  referenced_security_group_id = aws_security_group.ecs-sg.id
  from_port                    = var.redis_port
  to_port                      = var.redis_port
  ip_protocol                  = var.ip_protocol
}

# VPC Endpoint Security Group

resource "aws_security_group" "endpoint-sg" {
  name        = var.endpoint_sg_name
  description = var.endpoint_sg_description
  vpc_id      = var.vpc_id

  tags = {
    Name = var.endpoint_sg_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "endpoint_from_ecs" {
  security_group_id            = aws_security_group.endpoint-sg.id
  referenced_security_group_id = aws_security_group.ecs-sg.id
  from_port                    = var.https_port
  to_port                      = var.https_port
  ip_protocol                  = var.ip_protocol
}

# S3 Managed Prefix List

data "aws_prefix_list" "s3" {
  name = "com.amazonaws.${var.aws_region}.s3"
}

# ECS to S3 Gateway Endpoint

resource "aws_vpc_security_group_egress_rule" "ecs_to_s3" {
  security_group_id = aws_security_group.ecs-sg.id
  prefix_list_id    = data.aws_prefix_list.s3.id
  from_port         = var.https_port
  to_port           = var.https_port
  ip_protocol       = var.ip_protocol
}
