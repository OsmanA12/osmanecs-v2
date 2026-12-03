output "db_instance_id" {
  value = aws_db_instance.postgresql.id
}

output "db_instance_arn" {
  value = aws_db_instance.postgresql.arn
}

output "db_host" {
  value = aws_db_instance.postgresql.address
}

output "db_endpoint" {
  value = aws_db_instance.postgresql.endpoint
}

output "db_port" {
  value = aws_db_instance.postgresql.port
}

output "db_name" {
  value = aws_db_instance.postgresql.db_name
}

output "db_username" {
  value = aws_db_instance.postgresql.username
}


output "db_secret_arn" {
  value = try(
    aws_db_instance.postgresql.master_user_secret[0].secret_arn,
    null
  )
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.rds-subnet-group.name
}
