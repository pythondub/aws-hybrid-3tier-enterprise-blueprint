locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# checkov:skip=CKV2_AWS_38:DNSSEC signing requires us-east-1 KMS key and registrar DS delegation
# checkov:skip=CKV2_AWS_39:Route 53 public query logging requires CloudWatch Logs in us-east-1
resource "aws_route53_zone" "main" {
  name    = var.domain_name
  comment = "Managed by Terraform for ${local.name_prefix}"

  tags = {
    Name = "${local.name_prefix}-hosted-zone"
  }
}

resource "aws_route53_record" "app" {
  zone_id = aws_route53_zone.main.zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = var.alb_dns_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_health_check" "app" {
  fqdn              = var.domain_name
  port              = 443
  type              = "HTTPS"
  resource_path     = "/health"
  failure_threshold = 3
  request_interval  = 30

  tags = {
    Name = "${local.name_prefix}-https-healthcheck"
  }
}
