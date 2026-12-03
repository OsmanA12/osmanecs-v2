terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}

terraform {
  backend "s3" {
    bucket = "osmanecsv2-terraform-state"
    key    = "terraform.tfstate"
    region = "eu-west-2"
  }
}