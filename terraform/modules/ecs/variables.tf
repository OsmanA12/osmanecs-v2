variable "cluster_name" {
  type    = string
  default = "osmanecsv2-cluster"
}

variable "container_insights_setting_name" {
  type    = string
  default = "containerInsights"
}

variable "container_insights" {
  type    = string
  default = "enabled"
}

variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "network_mode" {
  type    = string
  default = "awsvpc"
}

variable "task_cpu" {
  type    = string
  default = "256"
}

variable "task_memory" {
  type    = string
  default = "512"
}

variable "launch_type" {
  type    = string
  default = "FARGATE"
}

variable "platform_version" {
  type    = string
  default = "LATEST"
}

variable "api_family" {
  type    = string
  default = "osmanecsv2-api"
}

variable "worker_family" {
  type    = string
  default = "osmanecsv2-worker"
}

variable "dashboard_family" {
  type    = string
  default = "osmanecsv2-dashboard"
}

variable "api_container_name" {
  type    = string
  default = "api-tdf"
}

variable "worker_container_name" {
  type    = string
  default = "worker-tdf"
}

variable "dashboard_container_name" {
  type    = string
  default = "dashboard-tdf"
}

variable "api_service_name" {
  type    = string
  default = "api-service"
}

variable "worker_service_name" {
  type    = string
  default = "worker-service"
}

variable "dashboard_service_name" {
  type    = string
  default = "dashboard-service"
}

variable "api_desired_count" {
  type    = number
  default = 2
}

variable "worker_desired_count" {
  type    = number
  default = 1
}

variable "dashboard_desired_count" {
  type    = number
  default = 1
}


variable "api_port" {
  type    = number
  default = 8080
}

variable "dashboard_port" {
  type    = number
  default = 8081
}

variable "api_protocol" {
  type    = string
  default = "tcp"
}

variable "dashboard_protocol" {
  type    = string
  default = "tcp"
}

variable "base_url" {
  type    = string
  default = "https://www.osmanurlshortnerapp.com"
}


variable "execution_role_arn" {
  type = string
}

variable "api_task_role_arn" {
  type = string
}

variable "worker_task_role_arn" {
  type = string
}

variable "ecs_deployment_role_arn" {
  type = string
}

variable "db_host" {
  type = string
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "db_name" {
  type = string
}

variable "db_secret_arn" {
  type = string
}

variable "redis_url" {
  type = string
}

variable "sqs_queue_url" {
  type = string
}

variable "api_log_group_name" {
  type = string
}

variable "worker_log_group_name" {
  type = string
}

variable "dashboard_log_group_name" {
  type = string
}

variable "api_alarm_names" {
  type = list(string)
}

variable "dashboard_alarm_names" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "assign_public_ip" {
  type    = bool
  default = false
}

variable "api_blue_tg_arn" {
  type = string
}

variable "api_green_tg_arn" {
  type = string
}

variable "dashboard_blue_tg_arn" {
  type = string
}

variable "dashboard_green_tg_arn" {
  type = string
}

variable "api_listener_rule_arn" {
  type = string
}

variable "dashboard_listener_rule_arn" {
  type = string
}

variable "deployment_strategy" {
  type    = string
  default = "BLUE_GREEN"
}

variable "bake_time_in_minutes" {
  type    = number
  default = 5
}

variable "health_check_grace_period" {
  type    = number
  default = 60
}
