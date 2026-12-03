output "queue_id" {
  value = aws_sqs_queue.sqs.id
}

output "queue_arn" {
  value = aws_sqs_queue.sqs.arn
}

output "queue_url" {
  value = aws_sqs_queue.sqs.url
}

output "queue_name" {
  value = aws_sqs_queue.sqs.name
}

output "dlq_id" {
  value = aws_sqs_queue.deadletter.id
}

output "dlq_arn" {
  value = aws_sqs_queue.deadletter.arn
}

output "dlq_url" {
  value = aws_sqs_queue.deadletter.url
}

output "dlq_name" {
  value = aws_sqs_queue.deadletter.name
}
