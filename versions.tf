terraform {
  required_version = ">= 1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.70"
    }
  }

  # Remote backend example for enterprise deployment (S3 native locking)
  # backend "s3" {
  #   bucket       = "enterprise-erp-tfstate-prod"
  #   key          = "hybrid-3tier/terraform.tfstate"
  #   region       = "eu-south-1"
  #   encrypt      = true
  #   use_lockfile = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Framework   = "AWS-Well-Architected"
    }
  }
}
