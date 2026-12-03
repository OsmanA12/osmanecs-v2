variable "domain_name" {
  type    = string
  default = "osmanurlshortnerapp.com"
}

variable "www_domain_name" {
  type    = string
  default = "www.osmanurlshortnerapp.com"
}

variable "subject_alternative_names" {
  type    = list(string)
  default = ["www.osmanurlshortnerapp.com"]
}

variable "validation_method" {
  type    = string
  default = "DNS"
}

variable "validation_ttl" {
  type    = number
  default = 60
}

variable "private_zone" {
  type    = bool
  default = false
}

variable "record_type" {
  type    = string
  default = "A"
}

variable "evaluate_target_health" {
  type    = bool
  default = true
}

variable "alb_dns_name" {
  type = string
}

variable "alb_zone_id" {
  type = string
}
