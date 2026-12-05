variable "project_name" {
  description = "Project prefix."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "domain_name" {
  description = "Primary domain name for the hosted zone and application endpoint."
  type        = string
}

variable "alb_dns_name" {
  description = "Target ALB DNS name."
  type        = string
}

variable "alb_zone_id" {
  description = "Target ALB canonical hosted zone ID."
  type        = string
}
