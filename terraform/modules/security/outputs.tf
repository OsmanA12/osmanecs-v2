
output "alb_sg_id" {
  value = aws_security_group.alb-sg.id
}

output "ecs_sg_id" {
  value = aws_security_group.ecs-sg.id
}

output "rds_sg_id" {
  value = aws_security_group.rds-sg.id
}

output "redis_sg_id" {
  value = aws_security_group.redis-sg.id
}

output "endpoint_sg_id" {
  value = aws_security_group.endpoint-sg.id
}

output "alb_sg_arn" {
  value = aws_security_group.alb-sg.arn
}

output "ecs_sg_arn" {
  value = aws_security_group.ecs-sg.arn
}

output "rds_sg_arn" {
  value = aws_security_group.rds-sg.arn
}

output "redis_sg_arn" {
  value = aws_security_group.redis-sg.arn
}

output "endpoint_sg_arn" {
  value = aws_security_group.endpoint-sg.arn
}
