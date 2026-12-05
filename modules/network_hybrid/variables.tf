variable "project_name" {
  description = "Project prefix."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "aws_region" {
  description = "AWS region."
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
}

variable "availability_zones" {
  description = "List of AZs."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs."
  type        = list(string)
}

variable "private_app_subnet_cidrs" {
  description = "Private application subnet CIDRs."
  type        = list(string)
}

variable "isolated_db_subnet_cidrs" {
  description = "Isolated database subnet CIDRs."
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "Use single NAT Gateway for cost optimization."
  type        = bool
}

variable "onprem_bgp_asn" {
  description = "On-premise Customer Gateway BGP ASN."
  type        = number
}

variable "onprem_gateway_ip" {
  description = "On-premise Customer Gateway static public IP."
  type        = string
}

variable "onprem_cidr" {
  description = "On-premise network CIDR block."
  type        = string
}

variable "kms_key_arn" {
  description = "KMS CMK ARN for encrypting CloudWatch Logs."
  type        = string
}
