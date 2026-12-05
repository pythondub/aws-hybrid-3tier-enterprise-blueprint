output "vpc_id" {
  description = "Enterprise VPC ID."
  value       = module.network_hybrid.vpc_id
}

output "vpn_connection_id" {
  description = "AWS Site-to-Site VPN Connection ID for on-premise integration."
  value       = module.network_hybrid.vpn_connection_id
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer."
  value       = module.compute_alb.alb_dns_name
}

output "rds_endpoint" {
  description = "Private endpoint of the Multi-AZ RDS PostgreSQL database."
  value       = module.data_rds_s3.rds_endpoint
}

output "route53_fqdn" {
  description = "Primary application FQDN managed by Route 53."
  value       = module.dns_route53.app_fqdn
}
