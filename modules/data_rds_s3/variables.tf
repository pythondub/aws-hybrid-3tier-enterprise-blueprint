variable "project_name" {
  description = "Project prefix."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "db_subnet_group_name" {
  description = "RDS DB subnet group name."
  type        = string
}

variable "db_security_group_id" {
  description = "RDS security group ID."
  type        = string
}

variable "kms_key_arn" {
  description = "KMS CMK ARN."
  type        = string
}

variable "kms_key_id" {
  description = "KMS CMK ID."
  type        = string
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
}
