variable "api_log_group_name" {
  type    = string
  default = "/ecs/osmanecsv2/api"
}

variable "worker_log_group_name" {
  type    = string
  default = "/ecs/osmanecsv2/worker"
}

variable "dashboard_log_group_name" {
  type    = string
  default = "/ecs/osmanecsv2/dashboard"
}

variable "retention_in_days" {
  type    = number
  default = 7
}

variable "tags" {
  type = map(string)

  default = {
    Environment = "production"
  }
}

variable "api_blue_alarm_name" {
  type    = string
  default = "api-tg1-5xx-errors"
}

variable "api_green_alarm_name" {
  type    = string
  default = "api-tg3-5xx-errors"
}

variable "dashboard_blue_alarm_name" {
  type    = string
  default = "dashboard-tg2-5xx-errors"
}

variable "dashboard_green_alarm_name" {
  type    = string
  default = "dashboard-tg4-5xx-errors"
}

variable "namespace" {
  type    = string
  default = "AWS/ApplicationELB"
}

variable "metric_name" {
  type    = string
  default = "HTTPCode_Target_5XX_Count"
}

variable "statistic" {
  type    = string
  default = "Sum"
}

variable "alarm_period" {
  type    = number
  default = 60
}

variable "evaluation_periods" {
  type    = number
  default = 1
}

variable "datapoints_to_alarm" {
  type    = number
  default = 1
}

variable "error_threshold" {
  type    = number
  default = 5
}

variable "comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "alb_arn_suffix" {
  type = string
}

variable "api_blue_tg_arn_suffix" {
  type = string
}

variable "api_green_tg_arn_suffix" {
  type = string
}

variable "dashboard_blue_tg_arn_suffix" {
  type = string
}

variable "dashboard_green_tg_arn_suffix" {
  type = string
}
