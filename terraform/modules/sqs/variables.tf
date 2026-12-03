variable "queue_name" {
  type    = string
  default = "osmanecsv2-sqs"
}

variable "delay_seconds" {
  type    = number
  default = 0
}

variable "message_retention_seconds" {
  type    = number
  default = 345600
}

variable "receive_wait_time_seconds" {
  type    = number
  default = 20
}

variable "visibility_timeout_seconds" {
  type    = number
  default = 30
}

variable "sqs_managed_sse_enabled" {
  type    = bool
  default = true
}

variable "max_receive_count" {
  type    = number
  default = 5
}

variable "dlq_name" {
  type    = string
  default = "osmanecsv2-dlq"
}

variable "dlq_retention_seconds" {
  type    = number
  default = 1209600
}

variable "tags" {
  type = map(string)

  default = {
    Environment = "development"
  }
}
