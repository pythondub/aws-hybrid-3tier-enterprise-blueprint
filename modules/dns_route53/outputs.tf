output "hosted_zone_id" {
  description = "Route 53 Hosted Zone ID."
  value       = aws_route53_zone.main.zone_id
}

output "app_fqdn" {
  description = "Primary FQDN pointing to the Application Load Balancer."
  value       = aws_route53_record.app.fqdn
}

output "health_check_id" {
  description = "Route 53 HTTPS Health Check ID."
  value       = aws_route53_health_check.app.id
}
