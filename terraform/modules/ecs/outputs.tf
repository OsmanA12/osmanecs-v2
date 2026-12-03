output "cluster_id" {
  value = aws_ecs_cluster.osmanecsv2-cluster.id
}

output "cluster_arn" {
  value = aws_ecs_cluster.osmanecsv2-cluster.arn
}

output "cluster_name" {
  value = aws_ecs_cluster.osmanecsv2-cluster.name
}

output "api_task_definition_arn" {
  value = aws_ecs_task_definition.api-tdf.arn
}

output "worker_task_definition_arn" {
  value = aws_ecs_task_definition.worker-tdf.arn
}

output "dashboard_task_definition_arn" {
  value = aws_ecs_task_definition.dashboard-tdf.arn
}

output "api_task_definition_family" {
  value = aws_ecs_task_definition.api-tdf.family
}

output "worker_task_definition_family" {
  value = aws_ecs_task_definition.worker-tdf.family
}

output "dashboard_task_definition_family" {
  value = aws_ecs_task_definition.dashboard-tdf.family
}

output "api_service_name" {
  value = aws_ecs_service.osmanecs-service.name
}

output "worker_service_name" {
  value = aws_ecs_service.worker.name
}

output "dashboard_service_name" {
  value = aws_ecs_service.dashboard.name
}

output "api_service_id" {
  value = aws_ecs_service.osmanecs-service.id
}

output "worker_service_id" {
  value = aws_ecs_service.worker.id
}

output "dashboard_service_id" {
  value = aws_ecs_service.dashboard.id
}
