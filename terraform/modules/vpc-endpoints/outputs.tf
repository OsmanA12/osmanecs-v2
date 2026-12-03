output "ecr_api_endpoint_id" {
  value = aws_vpc_endpoint.ecr-api.id
}

output "ecr_dkr_endpoint_id" {
  value = aws_vpc_endpoint.ecr-dkr.id
}


output "s3_endpoint_id" {
  value = aws_vpc_endpoint.s3.id
}

output "s3_prefix_list_id" {
  value = aws_vpc_endpoint.s3.prefix_list_id
}

output "cloudwatch_logs_endpoint_id" {
  value = aws_vpc_endpoint.cloudwatch-logs.id
}

output "sqs_endpoint_id" {
  value = aws_vpc_endpoint.sqs.id
}

output "secrets_manager_endpoint_id" {
  value = aws_vpc_endpoint.secrets-manager.id
}

