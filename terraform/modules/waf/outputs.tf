output "waf_id" {
  value = aws_wafv2_web_acl.waf.id
}

output "waf_arn" {
  value = aws_wafv2_web_acl.waf.arn
}

output "waf_name" {
  value = aws_wafv2_web_acl.waf.name
}

output "waf_capacity" {
  value = aws_wafv2_web_acl.waf.capacity
}

output "waf_log_group_name" {
  value = aws_cloudwatch_log_group.waf-log-group.name
}

output "waf_log_group_arn" {
  value = aws_cloudwatch_log_group.waf-log-group.arn
}