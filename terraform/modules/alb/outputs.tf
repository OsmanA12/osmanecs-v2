output "alb_arn" {
  value = aws_lb.osmanecs-alb.arn
}

output "alb_dns_name" {
  value = aws_lb.osmanecs-alb.dns_name
}

output "alb_zone_id" {
  value = aws_lb.osmanecs-alb.zone_id
}

output "http_listener_arn" {
  value = aws_lb_listener.front_end.arn
}

output "https_listener_arn" {
  value = aws_lb_listener.front_end_https.arn
}

output "api_listener_rule_arn" {
  value = aws_lb_listener_rule.api.arn
}

output "dashboard_listener_rule_arn" {
  value = aws_lb_listener_rule.dashboard.arn
}

output "api_blue_tg_arn" {
  value = aws_lb_target_group.osmanecs-tg1.arn
}

output "dashboard_blue_tg_arn" {
  value = aws_lb_target_group.osmanecs-tg2.arn
}

output "api_green_tg_arn" {
  value = aws_lb_target_group.osmanecs-tg3.arn
}

output "dashboard_green_tg_arn" {
  value = aws_lb_target_group.osmanecs-tg4.arn
}

output "alb_arn_suffix" {
  value = aws_lb.osmanecs-alb.arn_suffix
}

output "api_blue_tg_arn_suffix" {
  value = aws_lb_target_group.osmanecs-tg1.arn_suffix
}

output "api_green_tg_arn_suffix" {
  value = aws_lb_target_group.osmanecs-tg3.arn_suffix
}

output "dashboard_blue_tg_arn_suffix" {
  value = aws_lb_target_group.osmanecs-tg2.arn_suffix
}

output "dashboard_green_tg_arn_suffix" {
  value = aws_lb_target_group.osmanecs-tg4.arn_suffix
}

