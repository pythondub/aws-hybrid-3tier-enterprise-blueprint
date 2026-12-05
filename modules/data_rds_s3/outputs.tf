output "access_logs_bucket_id" {
  description = "S3 bucket ID for ALB and S3 access logs."
  value       = aws_s3_bucket.access_logs.id
}

output "assets_bucket_arn" {
  description = "ARN of the application assets S3 bucket."
  value       = aws_s3_bucket.assets.arn
}

output "rds_endpoint" {
  description = "RDS PostgreSQL endpoint."
  value       = aws_db_instance.main.endpoint
}
