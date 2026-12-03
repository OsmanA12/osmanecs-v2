variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "private_route_table_ids" {
  type = list(string)
}

variable "interface_endpoint_type" {
  type    = string
  default = "Interface"
}

variable "gateway_endpoint_type" {
  type    = string
  default = "Gateway"
}

variable "private_dns_enabled" {
  type    = bool
  default = true
}
