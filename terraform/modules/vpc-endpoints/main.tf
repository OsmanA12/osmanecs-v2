terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# VPC Endpoint for ECR API

resource "aws_vpc_endpoint" "ecr-api" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.ecr.api"
  vpc_endpoint_type = var.interface_endpoint_type

  subnet_ids         = var.private_subnet_ids
  security_group_ids = var.security_group_ids

  private_dns_enabled = var.private_dns_enabled
}

# VPC Endpoint for ECR DKR

resource "aws_vpc_endpoint" "ecr-dkr" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.ecr.dkr"
  vpc_endpoint_type = var.interface_endpoint_type

  subnet_ids         = var.private_subnet_ids
  security_group_ids = var.security_group_ids

  private_dns_enabled = var.private_dns_enabled
}

# VPC Endpoint for S3

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = var.gateway_endpoint_type

  route_table_ids = var.private_route_table_ids
}

# VPC Endpoint for CloudWatch Logs

resource "aws_vpc_endpoint" "cloudwatch-logs" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.logs"
  vpc_endpoint_type = var.interface_endpoint_type

  subnet_ids         = var.private_subnet_ids
  security_group_ids = var.security_group_ids

  private_dns_enabled = var.private_dns_enabled
}

# VPC Endpoint for SQS

resource "aws_vpc_endpoint" "sqs" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.sqs"
  vpc_endpoint_type = var.interface_endpoint_type

  subnet_ids         = var.private_subnet_ids
  security_group_ids = var.security_group_ids

  private_dns_enabled = var.private_dns_enabled
}

# VPC Endpoint for Secrets Manager

resource "aws_vpc_endpoint" "secrets-manager" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.secretsmanager"
  vpc_endpoint_type = var.interface_endpoint_type

  subnet_ids         = var.private_subnet_ids
  security_group_ids = var.security_group_ids

  private_dns_enabled = var.private_dns_enabled
}
