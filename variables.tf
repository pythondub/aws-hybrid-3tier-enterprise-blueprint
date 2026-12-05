variable "project_name" {
  description = "Short identifier for the workload and resource naming."
  type        = string
  default     = "erp-hybrid"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)."
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "aws_region" {
  description = "Target AWS region (Milan by default for Italian enterprise compliance)."
  type        = string
  default     = "eu-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the enterprise VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "availability_zones" {
  description = "Two Availability Zones for Multi-AZ high availability."
  type        = list(string)
  default     = ["eu-south-1a", "eu-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets (ALB and NAT Gateways)."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "private_app_subnet_cidrs" {
  description = "CIDR blocks for private application subnets (EC2 ASG)."
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]
}

variable "isolated_db_subnet_cidrs" {
  description = "CIDR blocks for isolated database subnets (RDS Multi-AZ)."
  type        = list(string)
  default     = ["10.20.21.0/24", "10.20.22.0/24"]
}

variable "single_nat_gateway" {
  description = "FinOps toggle: true uses 1 NAT GW (dev/staging), false deploys 1 per AZ (prod HA)."
  type        = bool
  default     = false
}

variable "onprem_bgp_asn" {
  description = "BGP ASN of the customer on-premise router/firewall."
  type        = number
  default     = 65000
}

variable "onprem_gateway_ip" {
  description = "Public static IP of the on-premise Customer Gateway (RFC 5737 documentation IP)."
  type        = string
  default     = "203.0.113.10"
}

variable "onprem_cidr" {
  description = "CIDR block of the on-premise ERP/warehouse network."
  type        = string
  default     = "192.168.100.0/24"
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
  default     = "erpcore"
}

variable "db_instance_class" {
  description = "RDS instance class (Graviton-based for price/performance FinOps)."
  type        = string
  default     = "db.t4g.medium"
}

variable "app_instance_type" {
  description = "EC2 instance type for the application Auto Scaling Group."
  type        = string
  default     = "t3.small"
}

variable "asg_min_size" {
  description = "Minimum number of EC2 instances in the ASG."
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Maximum number of EC2 instances in the ASG."
  type        = number
  default     = 6
}

variable "asg_desired_capacity" {
  description = "Desired number of EC2 instances in the ASG."
  type        = number
  default     = 2
}

variable "domain_name" {
  description = "Root domain name for Route 53 hosted zone and ALB alias."
  type        = string
  default     = "erp.example-enterprise.it"
}

variable "acm_certificate_arn" {
  description = "ARN of the ACM TLS certificate for the HTTPS ALB listener."
  type        = string
  default     = "arn:aws:acm:eu-south-1:123456789012:certificate/00000000-0000-0000-0000-000000000000"
}
