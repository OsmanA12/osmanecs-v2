terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# IAM Task Execution Role

resource "aws_iam_role" "task-execution-role" {
  name = var.task_execution_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "task-execution-policy" {
  role       = aws_iam_role.task-execution-role.name
  policy_arn = var.task_execution_policy_arn
}

# Secrets Manager Permissions

resource "aws_iam_role_policy" "secrets-manager-policy" {
  name = var.secrets_manager_policy_name
  role = aws_iam_role.task-execution-role.name 

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "secretsmanager:GetSecretValue"
        Effect   = "Allow"
        Resource = var.db_secret_arn
      }
    ]
  })
}

# API Task Role

resource "aws_iam_role" "api-task-role" {
  name = var.api_task_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })
}

# API SQS Permissions

resource "aws_iam_role_policy" "api-task-policy" {
  name = var.api_task_policy_name
  role = aws_iam_role.api-task-role.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "sqs:SendMessage"
        Effect   = "Allow"
        Resource = var.sqs_queue_arn
      }
    ]
  })
}

# Worker Task Role

resource "aws_iam_role" "worker-task-role" {
  name = var.worker_task_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })
}

# Worker SQS Permissions

resource "aws_iam_role_policy" "worker-task-policy" {
  name = var.worker_task_policy_name
  role = aws_iam_role.worker-task-role.name 

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sqs:ReceiveMessage",
          "sqs:DeleteMessage",
          "sqs:GetQueueAttributes",
          "sqs:ChangeMessageVisibility"
        ]
        Effect   = "Allow"
        Resource = var.sqs_queue_arn
      }
    ]
  })
}

# IAM Role for ECS Blue/Green Deployment

resource "aws_iam_role" "ecs-deployment-role" {
  name = var.ecs_deployment_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ecs.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs-deployment-policy" {
  role       = aws_iam_role.ecs-deployment-role.name
  policy_arn = var.ecs_deployment_policy_arn
}
