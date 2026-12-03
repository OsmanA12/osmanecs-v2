terraform {
  required_version = ">= 1.13.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
}

# RDS Instance

resource "aws_db_instance" "postgresql" {
  identifier     = var.db_identifier
  engine         = var.db_engine
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage = var.allocated_storage
  storage_type      = var.storage_type
  storage_encrypted = var.storage_encrypted

  db_name  = var.db_name
  username = var.db_username
  port     = var.db_port

  manage_master_user_password = var.manage_master_user_password

  db_subnet_group_name = aws_db_subnet_group.rds-subnet-group.name

  vpc_security_group_ids = var.security_group_ids

  publicly_accessible = var.publicly_accessible
  multi_az            = var.multi_az

  backup_retention_period = var.backup_retention_period
  backup_window           = var.backup_window

  skip_final_snapshot = var.skip_final_snapshot

  tags = {
    Name = var.db_identifier
  }
}

# RDS Subnet Group

resource "aws_db_subnet_group" "rds-subnet-group" {
  name       = var.db_subnet_group_name
  subnet_ids = var.private_subnet_ids
}
