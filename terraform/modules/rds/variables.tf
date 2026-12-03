variable "db_identifier" {
  type    = string
  default = "osmanecsv2-postgresql"
}

variable "db_engine" {
  type    = string
  default = "postgres"
}

variable "db_engine_version" {
  type    = string
  default = "16"
}

variable "db_instance_class" {
  type    = string
  default = "db.t4g.micro"
}

variable "db_name" {
  type    = string
  default = "shortener"
}

variable "db_username" {
  type    = string
  default = "postgres"
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "allocated_storage" {
  type    = number
  default = 20
}

variable "storage_type" {
  type    = string
  default = "gp3"
}

variable "storage_encrypted" {
  type    = bool
  default = true
}

variable "manage_master_user_password" {
  type    = bool
  default = true
}

variable "db_subnet_group_name" {
  type    = string
  default = "rds-subnet-group"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "publicly_accessible" {
  type    = bool
  default = false
}

variable "multi_az" {
  type    = bool
  default = false
}

variable "backup_retention_period" {
  type    = number
  default = 5
}

variable "backup_window" {
  type    = string
  default = "07:00-09:00"
}

variable "skip_final_snapshot" {
  type    = bool
  default = true
}
