terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# ECS Cluster

resource "aws_ecs_cluster" "osmanecsv2-cluster" {
  name = var.cluster_name

  setting {
    name  = var.container_insights_setting_name
    value = var.container_insights
  }
}

# API Task Definition

resource "aws_ecs_task_definition" "api-tdf" {
  family                   = var.api_family
  network_mode             = var.network_mode
  cpu                      = var.task_cpu
  memory                   = var.task_memory
  requires_compatibilities = ["FARGATE"]

  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.api_task_role_arn

  container_definitions = jsonencode([
    {
      name      = var.api_container_name
      image     = "${data.aws_ecr_repository.osmanecsv2-ecr.repository_url}:api"
      essential = true

      portMappings = [
        {
          containerPort = var.api_port
          hostPort      = var.api_port
          protocol      = var.api_protocol
        }
      ]

      environment = [
        {
          name  = "PORT"
          value = tostring(var.api_port)
        },
        {
          name  = "BASE_URL"
          value = var.base_url
        },
        {
          name  = "AWS_REGION"
          value = var.aws_region
        },
        {
          name  = "DB_HOST"
          value = var.db_host
        },
        {
          name  = "DB_PORT"
          value = tostring(var.db_port)
        },
        {
          name  = "DB_NAME"
          value = var.db_name
        },
        {
          name  = "REDIS_URL"
          value = var.redis_url
        },
        {
          name  = "SQS_QUEUE_URL"
          value = var.sqs_queue_url
        }
      ]

      secrets = [
        {
          name      = "DB_USERNAME"
          valueFrom = "${var.db_secret_arn}:username::"
        },
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.db_secret_arn}:password::"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          awslogs-group         = var.api_log_group_name
          awslogs-region        = var.aws_region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }

}

# API Service

resource "aws_ecs_service" "osmanecs-service" {
  name                              = var.api_service_name
  cluster                           = aws_ecs_cluster.osmanecsv2-cluster.id
  task_definition                   = aws_ecs_task_definition.api-tdf.arn
  desired_count                     = var.api_desired_count
  launch_type                       = var.launch_type
  platform_version                  = var.platform_version
  health_check_grace_period_seconds = var.health_check_grace_period

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = var.security_group_ids
    assign_public_ip = var.assign_public_ip
  }

  load_balancer {
    target_group_arn = var.api_blue_tg_arn
    container_name   = var.api_container_name
    container_port   = var.api_port

    advanced_configuration {
      alternate_target_group_arn = var.api_green_tg_arn
      production_listener_rule   = var.api_listener_rule_arn
      role_arn                   = var.ecs_deployment_role_arn
    }
  }

  deployment_controller {
    type = "ECS"
  }

  deployment_configuration {
    strategy             = var.deployment_strategy
    bake_time_in_minutes = var.bake_time_in_minutes
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  alarms {
    alarm_names = var.api_alarm_names
    enable      = true
    rollback    = true
  }

   lifecycle {
    ignore_changes = [task_definition]
  }
}

# Worker Task Definition

resource "aws_ecs_task_definition" "worker-tdf" {
  family                   = var.worker_family
  requires_compatibilities = ["FARGATE"]
  network_mode             = var.network_mode

  cpu    = var.task_cpu
  memory = var.task_memory

  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.worker_task_role_arn

  container_definitions = jsonencode([
    {
      name      = var.worker_container_name
      image     = "${data.aws_ecr_repository.osmanecsv2-ecr.repository_url}:worker"
      essential = true

      environment = [
        {
          name  = "AWS_REGION"
          value = var.aws_region
        },
        {
          name  = "DB_HOST"
          value = var.db_host
        },
        {
          name  = "DB_PORT"
          value = tostring(var.db_port)
        },
        {
          name  = "DB_NAME"
          value = var.db_name
        },
        {
          name  = "SQS_QUEUE_URL"
          value = var.sqs_queue_url
        }
      ]

      secrets = [
        {
          name      = "DB_USERNAME"
          valueFrom = "${var.db_secret_arn}:username::"
        },
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.db_secret_arn}:password::"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          awslogs-group         = var.worker_log_group_name
          awslogs-region        = var.aws_region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }
}

# Worker Service

resource "aws_ecs_service" "worker" {
  name             = var.worker_service_name
  cluster          = aws_ecs_cluster.osmanecsv2-cluster.id
  task_definition  = aws_ecs_task_definition.worker-tdf.arn
  desired_count    = var.worker_desired_count
  launch_type      = var.launch_type
  platform_version = var.platform_version

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = var.security_group_ids
    assign_public_ip = var.assign_public_ip
  }

   lifecycle {
    ignore_changes = [task_definition]
  }
}

# Dashboard Task Definition

resource "aws_ecs_task_definition" "dashboard-tdf" {
  family                   = var.dashboard_family
  requires_compatibilities = ["FARGATE"]
  network_mode             = var.network_mode

  cpu    = var.task_cpu
  memory = var.task_memory

  execution_role_arn = var.execution_role_arn

  container_definitions = jsonencode([
    {
      name      = var.dashboard_container_name
      image     = "${data.aws_ecr_repository.osmanecsv2-ecr.repository_url}:dashboard"
      essential = true

      portMappings = [
        {
          containerPort = var.dashboard_port
          hostPort      = var.dashboard_port
          protocol      = var.dashboard_protocol
        }
      ]

      environment = [
        {
          name  = "PORT"
          value = tostring(var.dashboard_port)
        },
        {
          name  = "DB_HOST"
          value = var.db_host
        },
        {
          name  = "DB_PORT"
          value = tostring(var.db_port)
        },
        {
          name  = "DB_NAME"
          value = var.db_name
        }
      ]

      secrets = [
        {
          name      = "DB_USERNAME"
          valueFrom = "${var.db_secret_arn}:username::"
        },
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.db_secret_arn}:password::"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          awslogs-group         = var.dashboard_log_group_name
          awslogs-region        = var.aws_region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}

# Dashboard Service

resource "aws_ecs_service" "dashboard" {
  name                              = var.dashboard_service_name
  cluster                           = aws_ecs_cluster.osmanecsv2-cluster.id
  task_definition                   = aws_ecs_task_definition.dashboard-tdf.arn
  desired_count                     = var.dashboard_desired_count
  launch_type                       = var.launch_type
  platform_version                  = var.platform_version
  health_check_grace_period_seconds = var.health_check_grace_period

  deployment_controller {
    type = "ECS"
  }

  deployment_configuration {
    strategy             = "BLUE_GREEN"
    bake_time_in_minutes = var.bake_time_in_minutes
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  alarms {
    alarm_names = var.dashboard_alarm_names
    enable      = true
    rollback    = true
  }

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = var.security_group_ids
    assign_public_ip = var.assign_public_ip
  }

  load_balancer {
    target_group_arn = var.dashboard_blue_tg_arn
    container_name   = var.dashboard_container_name
    container_port   = var.dashboard_port

    advanced_configuration {
      alternate_target_group_arn = var.dashboard_green_tg_arn
      production_listener_rule   = var.dashboard_listener_rule_arn
      role_arn                   = var.ecs_deployment_role_arn
    }
  }
   lifecycle {
    ignore_changes = [task_definition]
  }
}

data "aws_ecr_repository" "osmanecsv2-ecr" {
  name = "osmanecsv2-ecr"
}