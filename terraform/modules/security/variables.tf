variable "vpc_id" {
  type = string
}

variable "alb_sg_name" {
  type    = string
  default = "alb-sg"
}

variable "alb_sg_description" {
  type    = string
  default = "Security group for ALB"
}

variable "ecs_sg_name" {
  type    = string
  default = "ecs-sg"
}

variable "ecs_sg_description" {
  type    = string
  default = "Security group for ECS tasks"
}

variable "rds_sg_name" {
  type    = string
  default = "rds-sg"
}

variable "rds_sg_description" {
  type    = string
  default = "Security group for RDS"
}

variable "redis_sg_name" {
  type    = string
  default = "redis-sg"
}

variable "redis_sg_description" {
  type    = string
  default = "Security group for Redis"
}

variable "endpoint_sg_name" {
  type    = string
  default = "endpoint-sg"
}

variable "endpoint_sg_description" {
  type    = string
  default = "Security group for VPC interface endpoints"
}

variable "public_cidr" {
  type    = string
  default = "0.0.0.0/0"
}

variable "ip_protocol" {
  type    = string
  default = "tcp"
}

variable "http_port" {
  type    = number
  default = 80
}

variable "https_port" {
  type    = number
  default = 443
}

variable "api_port" {
  type    = number
  default = 8080
}

variable "dashboard_port" {
  type    = number
  default = 8081
}

variable "rds_port" {
  type    = number
  default = 5432
}

variable "redis_port" {
  type    = number
  default = 6379
}

variable "aws_region" {
  type    = string
  default = "eu-west-2"
}