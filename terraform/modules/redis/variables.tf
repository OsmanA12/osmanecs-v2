variable "cluster_id" {
  type    = string
  default = "cluster-redis"
}

variable "engine" {
  type    = string
  default = "redis"
}

variable "node_type" {
  type    = string
  default = "cache.t4g.micro"
}

variable "num_cache_nodes" {
  type    = number
  default = 1
}

variable "parameter_group_name" {
  type    = string
  default = "default.redis7"
}

variable "engine_version" {
  type    = string
  default = "7.1"
}

variable "port" {
  type    = number
  default = 6379
}

variable "subnet_group_name" {
  type    = string
  default = "redis-subnet"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}
