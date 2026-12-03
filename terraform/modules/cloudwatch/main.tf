terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# CloudWatch Log Groups

resource "aws_cloudwatch_log_group" "api-log-group" {
  name              = var.api_log_group_name
  retention_in_days = var.retention_in_days

  tags = merge(var.tags, {
    Application = var.api_log_group_name
  })
}

resource "aws_cloudwatch_log_group" "worker-log-group" {
  name              = var.worker_log_group_name
  retention_in_days = var.retention_in_days

  tags = merge(var.tags, {
    Application = var.worker_log_group_name
  })
}

resource "aws_cloudwatch_log_group" "dashboard-log-group" {
  name              = var.dashboard_log_group_name
  retention_in_days = var.retention_in_days

  tags = merge(var.tags, {
    Application = var.dashboard_log_group_name
  })
}

# CloudWatch Alarms

# API - Blue

resource "aws_cloudwatch_metric_alarm" "api-tg1-errors" {
  alarm_name          = var.api_blue_alarm_name
  namespace           = var.namespace
  metric_name         = var.metric_name
  statistic           = "Sum"
  period              = var.alarm_period
  evaluation_periods  = var.evaluation_periods
  datapoints_to_alarm = var.datapoints_to_alarm
  threshold           = var.error_threshold
  comparison_operator = var.comparison_operator
  treat_missing_data  = var.treat_missing_data

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.api_blue_tg_arn_suffix
  }
}

# API - Green

resource "aws_cloudwatch_metric_alarm" "api-tg3-errors" {
  alarm_name          = var.api_green_alarm_name
  namespace           = var.namespace
  metric_name         = var.metric_name
  statistic           = var.statistic
  period              = var.alarm_period
  evaluation_periods  = var.evaluation_periods
  datapoints_to_alarm = var.datapoints_to_alarm
  threshold           = var.error_threshold
  comparison_operator = var.comparison_operator
  treat_missing_data  = var.treat_missing_data

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.api_green_tg_arn_suffix
  }
}

# Dashboard - Blue

resource "aws_cloudwatch_metric_alarm" "dashboard-tg2-errors" {
  alarm_name          = var.dashboard_blue_alarm_name
  namespace           = var.namespace
  metric_name         = var.metric_name
  statistic           = var.statistic
  period              = var.alarm_period
  evaluation_periods  = var.evaluation_periods
  datapoints_to_alarm = var.datapoints_to_alarm
  threshold           = var.error_threshold
  comparison_operator = var.comparison_operator
  treat_missing_data  = var.treat_missing_data

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.dashboard_blue_tg_arn_suffix
  }
}

# Dashboard - Green

resource "aws_cloudwatch_metric_alarm" "dashboard-tg4-errors" {
  alarm_name          = var.dashboard_green_alarm_name
  namespace           = var.namespace
  metric_name         = var.metric_name
  statistic           = var.statistic
  period              = var.alarm_period
  evaluation_periods  = var.evaluation_periods
  datapoints_to_alarm = var.datapoints_to_alarm
  threshold           = var.error_threshold
  comparison_operator = var.comparison_operator
  treat_missing_data  = var.treat_missing_data

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.dashboard_green_tg_arn_suffix
  }
}
