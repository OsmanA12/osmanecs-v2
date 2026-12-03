variable "vpc_name" {
  type    = string
  default = "osmanecsv2-vpc"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "enable_dns_support" {
  type    = bool
  default = true
}

variable "enable_dns_hostnames" {
  type    = bool
  default = true
}

variable "availability_zone_1" {
  type    = string
  default = "eu-west-2a"
}

variable "availability_zone_2" {
  type    = string
  default = "eu-west-2b"
}

variable "subnet1_name" {
  type    = string
  default = "osmanecsv2-subnet-1"
}

variable "subnet2_name" {
  type    = string
  default = "osmanecsv2-subnet-2"
}

variable "subnet3_name" {
  type    = string
  default = "osmanecsv2-subnet-3"
}

variable "subnet4_name" {
  type    = string
  default = "osmanecsv2-subnet-4"
}

variable "subnet1_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "subnet2_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "subnet3_cidr" {
  type    = string
  default = "10.0.3.0/24"
}

variable "subnet4_cidr" {
  type    = string
  default = "10.0.4.0/24"
}

variable "igw_name" {
  type    = string
  default = "osmanecsv2-igw"
}

variable "public_route_table_name" {
  type    = string
  default = "osmanecsv2-public-rt"
}

variable "private_route_table_name" {
  type    = string
  default = "osmanecsv2-private-rt"
}

variable "public_route_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
