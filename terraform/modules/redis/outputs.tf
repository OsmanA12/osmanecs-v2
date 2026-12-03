output "cluster_id" {
  value = aws_elasticache_cluster.redis.id
}

output "cluster_arn" {
  value = aws_elasticache_cluster.redis.arn
}

output "redis_host" {
  value = aws_elasticache_cluster.redis.cache_nodes[0].address
}

output "redis_port" {
  value = aws_elasticache_cluster.redis.port
}

output "redis_url" {
  value = "redis://${aws_elasticache_cluster.redis.cache_nodes[0].address}:${aws_elasticache_cluster.redis.port}"
}

output "subnet_group_name" {
  value = aws_elasticache_subnet_group.redis-subnet.name
}
