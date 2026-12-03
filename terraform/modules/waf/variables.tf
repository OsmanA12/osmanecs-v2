variable "waf_name" {
  type    = string
  default = "osmanecsv2-waf"
}

variable "waf_description" {
  type    = string
  default = "Web Application Firewall for ECS V2"
}

variable "scope" {
  type    = string
  default = "REGIONAL"
}

variable "alb_arn" {
  type = string
}

variable "cloudwatch_metrics_enabled" {
  type    = bool
  default = true
}

variable "sampled_requests_enabled" {
  type    = bool
  default = true
}

variable "rate_limit" {
  type    = number
  default = 1000
}

variable "aggregate_key_type" {
  type    = string
  default = "IP"
}

variable "evaluation_window_sec" {
  type    = number
  default = 300
}

variable "log_group_name" {
  type    = string
  default = "aws-waf-logs-osmanecsv2"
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