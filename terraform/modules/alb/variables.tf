variable "alb_name" {
  type    = string
  default = "osmanecs-alb"
}

variable "internal" {
  type    = bool
  default = false
}

variable "load_balancer_type" {
  type    = string
  default = "application"
}

variable "security_group_ids" {
  type = list(string)
}

variable "subnet_ids" {
  type = list(string)
}

variable "enable_deletion_protection" {
  type    = bool
  default = false
}

variable "tags" {
  type = map(string)

  default = {
    Environment = "production"
  }
}

variable "http_port" {
  type    = number
  default = 80
}

variable "http_protocol" {
  type    = string
  default = "HTTP"
}

variable "redirect_status_code" {
  type    = string
  default = "HTTP_301"
}


variable "https_port" {
  type    = number
  default = 443
}

variable "https_protocol" {
  type    = string
  default = "HTTPS"
}

variable "ssl_policy" {
  type    = string
  default = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

variable "certificate_arn" {
  type = string
}


variable "api_priority" {
  type    = number
  default = 200
}

variable "dashboard_priority" {
  type    = number
  default = 100
}

variable "api_path_patterns" {
  type    = list(string)
  default = ["/*"]
}

variable "dashboard_path_patterns" {
  type    = list(string)
  default = ["/summary", "/url/*", "/top", "/recent"]
}


variable "blue_weight" {
  type    = number
  default = 100
}

variable "green_weight" {
  type    = number
  default = 0
}

variable "api_blue_tg_name" {
  type    = string
  default = "osmanecs-tg1"
}

variable "dashboard_blue_tg_name" {
  type    = string
  default = "osmanecs-tg2"
}

variable "api_green_tg_name" {
  type    = string
  default = "osmanecs-tg3"
}

variable "dashboard_green_tg_name" {
  type    = string
  default = "osmanecs-tg4"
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
  default = "HTTP"
}

variable "dashboard_protocol" {
  type    = string
  default = "HTTP"
}

variable "vpc_id" {
  type = string
}

variable "target_type" {
  type    = string
  default = "ip"
}

variable "health_check_path" {
  type    = string
  default = "/healthz"
}
