output "certificate_arn" {
  value = aws_acm_certificate_validation.example.certificate_arn
}

output "hosted_zone_id" {
  value = data.aws_route53_zone.primary.zone_id
}

output "www_domain_name" {
  value = aws_route53_record.www.fqdn
}

output "root_domain_name" {
  value = aws_route53_record.root.fqdn
}
