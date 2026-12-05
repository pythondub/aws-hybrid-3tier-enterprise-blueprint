output "vpc_id" {
  description = "ID of the enterprise VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs."
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "List of private application subnet IDs."
  value       = aws_subnet.private_app[*].id
}

output "isolated_db_subnet_ids" {
  description = "List of isolated database subnet IDs."
  value       = aws_subnet.isolated_db[*].id
}

output "db_subnet_group_name" {
  description = "Name of the RDS DB subnet group."
  value       = aws_db_subnet_group.rds.name
}

output "alb_security_group_id" {
  description = "ALB security group ID."
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "Application tier security group ID."
  value       = aws_security_group.app.id
}

output "db_security_group_id" {
  description = "Database tier security group ID."
  value       = aws_security_group.db.id
}

output "vpn_connection_id" {
  description = "Site-to-Site VPN connection ID."
  value       = aws_vpn_connection.onprem.id
}
