variable "task_execution_role_name" {
  type    = string
  default = "task-execution-role"
}

variable "api_task_role_name" {
  type    = string
  default = "osmanecsv2-api-task-role"
}

variable "worker_task_role_name" {
  type    = string
  default = "osmanecsv2-worker-task-role"
}

variable "ecs_deployment_role_name" {
  type    = string
  default = "osmanecsv2-ecs-deployment-role"
}

variable "secrets_manager_policy_name" {
  type    = string
  default = "secrets-manager-policy"
}

variable "api_task_policy_name" {
  type    = string
  default = "api-task-policy"
}

variable "worker_task_policy_name" {
  type    = string
  default = "worker-task-policy"
}

variable "task_execution_policy_arn" {
  type    = string
  default = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

variable "ecs_deployment_policy_arn" {
  type    = string
  default = "arn:aws:iam::aws:policy/AmazonECSInfrastructureRolePolicyForLoadBalancers"
}

variable "db_secret_arn" {
  type = string
}

variable "sqs_queue_arn" {
  type = string
}
