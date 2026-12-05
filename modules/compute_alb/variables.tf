variable "project_name" {
  description = "Project prefix."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "vpc_id" {
  description = "Enterprise VPC ID."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer."
  type        = list(string)
}

variable "private_app_subnet_ids" {
  description = "Private application subnet IDs for the EC2 Auto Scaling Group."
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Security group ID attached to the ALB."
  type        = string
}

variable "app_security_group_id" {
  description = "Security group ID attached to EC2 application instances."
  type        = string
}

variable "kms_key_arn" {
  description = "KMS CMK ARN for EBS volume encryption and S3 object decryption."
  type        = string
}

variable "acm_certificate_arn" {
  description = "ACM TLS certificate ARN for the ALB HTTPS listener."
  type        = string
}

variable "access_logs_bucket_id" {
  description = "S3 bucket ID for ALB access logs."
  type        = string
}

variable "assets_bucket_arn" {
  description = "ARN of the application assets S3 bucket for scoped IAM access."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for application servers."
  type        = string
}

variable "min_size" {
  description = "Minimum ASG instance count."
  type        = number
}

variable "max_size" {
  description = "Maximum ASG instance count."
  type        = number
}

variable "desired_capacity" {
  description = "Desired ASG instance count."
  type        = number
}
