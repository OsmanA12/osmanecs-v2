terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# Redis Cluster

resource "aws_elasticache_cluster" "redis" {
  cluster_id           = var.cluster_id
  engine               = var.engine
  node_type            = var.node_type
  num_cache_nodes      = var.num_cache_nodes
  parameter_group_name = var.parameter_group_name
  engine_version       = var.engine_version
  port                 = var.port

  subnet_group_name = aws_elasticache_subnet_group.redis-subnet.name

  security_group_ids = var.security_group_ids
}

# Redis Subnet Group

resource "aws_elasticache_subnet_group" "redis-subnet" {
  name       = var.subnet_group_name
  subnet_ids = var.private_subnet_ids
}
