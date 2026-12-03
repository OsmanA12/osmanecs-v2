output "execution_role_arn" {
  value = aws_iam_role.task-execution-role.arn
}

output "api_task_role_arn" {
  value = aws_iam_role.api-task-role.arn
}

output "worker_task_role_arn" {
  value = aws_iam_role.worker-task-role.arn
}

output "ecs_deployment_role_arn" {
  value = aws_iam_role.ecs-deployment-role.arn
}

output "task_execution_role_name" {
  value = aws_iam_role.task-execution-role.name
}

output "api_task_role_name" {
  value = aws_iam_role.api-task-role.name
}

output "worker_task_role_name" {
  value = aws_iam_role.worker-task-role.name
}

output "ecs_deployment_role_name" {
  value = aws_iam_role.ecs-deployment-role.name
}
