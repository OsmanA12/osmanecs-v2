terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# Application Load Balancer

resource "aws_lb" "osmanecs-alb" {
  name                       = var.alb_name
  internal                   = var.internal
  load_balancer_type         = var.load_balancer_type
  security_groups            = var.security_group_ids
  subnets                    = var.subnet_ids
  enable_deletion_protection = var.enable_deletion_protection

  tags = var.tags
}

# HTTP Listener

resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.osmanecs-alb.arn
  port              = var.http_port
  protocol          = var.http_protocol

  default_action {
    type = "redirect"

    redirect {
      port        = var.https_port
      protocol    = var.https_protocol
      status_code = var.redirect_status_code
    }
  }
}

# HTTPS Listener

resource "aws_lb_listener" "front_end_https" {
  load_balancer_arn = aws_lb.osmanecs-alb.arn
  port              = var.https_port
  protocol          = var.https_protocol
  ssl_policy        = var.ssl_policy
  certificate_arn   = var.certificate_arn

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "Not found"
      status_code  = "404"
    }
  }
}

# API Blue/Green Listener Rule

resource "aws_lb_listener_rule" "api" {
  listener_arn = aws_lb_listener.front_end_https.arn
  priority     = var.api_priority

  action {
    type = "forward"

    forward {
      target_group {
        arn    = aws_lb_target_group.osmanecs-tg1.arn
        weight = var.blue_weight
      }

      target_group {
        arn    = aws_lb_target_group.osmanecs-tg3.arn
        weight = var.green_weight
      }
    }
  }

  condition {
    path_pattern {
      values = var.api_path_patterns
    }
  }

  lifecycle {
    ignore_changes = [action]
  }
}

# Dashboard Blue/Green Listener Rule

resource "aws_lb_listener_rule" "dashboard" {
  listener_arn = aws_lb_listener.front_end_https.arn
  priority     = var.dashboard_priority

  action {
    type = "forward"

    forward {
      target_group {
        arn    = aws_lb_target_group.osmanecs-tg2.arn
        weight = var.blue_weight
      }

      target_group {
        arn    = aws_lb_target_group.osmanecs-tg4.arn
        weight = var.green_weight
      }
    }
  }

  condition {
    path_pattern {
      values = var.dashboard_path_patterns
    }
  }

  lifecycle {
    ignore_changes = [action]
  }
}

# Target Groups

# API - Blue

resource "aws_lb_target_group" "osmanecs-tg1" {
  name        = var.api_blue_tg_name
  port        = var.api_port
  protocol    = var.api_protocol
  vpc_id      = var.vpc_id
  target_type = var.target_type

  health_check {
    path = var.health_check_path
  }
}

# Dashboard - Blue

resource "aws_lb_target_group" "osmanecs-tg2" {
  name        = var.dashboard_blue_tg_name
  port        = var.dashboard_port
  protocol    = var.dashboard_protocol
  vpc_id      = var.vpc_id
  target_type = var.target_type

  health_check {
    path = var.health_check_path
  }
}

# API - Green

resource "aws_lb_target_group" "osmanecs-tg3" {
  name        = var.api_green_tg_name
  port        = var.api_port
  protocol    = var.api_protocol
  vpc_id      = var.vpc_id
  target_type = var.target_type

  health_check {
    path = var.health_check_path
  }
}

# Dashboard - Green

resource "aws_lb_target_group" "osmanecs-tg4" {
  name        = var.dashboard_green_tg_name
  port        = var.dashboard_port
  protocol    = var.dashboard_protocol
  vpc_id      = var.vpc_id
  target_type = var.target_type

  health_check {
    path = var.health_check_path
  }
}
