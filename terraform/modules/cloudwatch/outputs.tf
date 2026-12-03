output "api_log_group_name" {
  value = aws_cloudwatch_log_group.api-log-group.name
}

output "worker_log_group_name" {
  value = aws_cloudwatch_log_group.worker-log-group.name
}

output "dashboard_log_group_name" {
  value = aws_cloudwatch_log_group.dashboard-log-group.name
}

output "api_log_group_arn" {
  value = aws_cloudwatch_log_group.api-log-group.arn
}

output "worker_log_group_arn" {
  value = aws_cloudwatch_log_group.worker-log-group.arn
}

output "dashboard_log_group_arn" {
  value = aws_cloudwatch_log_group.dashboard-log-group.arn
}

output "api_blue_alarm_name" {
  value = aws_cloudwatch_metric_alarm.api-tg1-errors.alarm_name
}

output "api_green_alarm_name" {
  value = aws_cloudwatch_metric_alarm.api-tg3-errors.alarm_name
}

output "dashboard_blue_alarm_name" {
  value = aws_cloudwatch_metric_alarm.dashboard-tg2-errors.alarm_name
}

output "dashboard_green_alarm_name" {
  value = aws_cloudwatch_metric_alarm.dashboard-tg4-errors.alarm_name
}
