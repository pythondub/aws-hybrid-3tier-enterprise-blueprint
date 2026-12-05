module "network_hybrid" {
  source = "./modules/network_hybrid"

  project_name             = var.project_name
  environment              = var.environment
  aws_region               = var.aws_region
  vpc_cidr                 = var.vpc_cidr
  availability_zones       = var.availability_zones
  public_subnet_cidrs      = var.public_subnet_cidrs
  private_app_subnet_cidrs = var.private_app_subnet_cidrs
  isolated_db_subnet_cidrs = var.isolated_db_subnet_cidrs
  single_nat_gateway       = var.single_nat_gateway
  onprem_bgp_asn           = var.onprem_bgp_asn
  onprem_gateway_ip        = var.onprem_gateway_ip
  onprem_cidr              = var.onprem_cidr
  kms_key_arn              = aws_kms_key.main.arn
}

module "data_rds_s3" {
  source = "./modules/data_rds_s3"

  project_name         = var.project_name
  environment          = var.environment
  db_subnet_group_name = module.network_hybrid.db_subnet_group_name
  db_security_group_id = module.network_hybrid.db_security_group_id
  kms_key_arn          = aws_kms_key.main.arn
  kms_key_id           = aws_kms_key.main.key_id
  db_name              = var.db_name
  db_instance_class    = var.db_instance_class
}

module "compute_alb" {
  source = "./modules/compute_alb"

  project_name           = var.project_name
  environment            = var.environment
  vpc_id                 = module.network_hybrid.vpc_id
  public_subnet_ids      = module.network_hybrid.public_subnet_ids
  private_app_subnet_ids = module.network_hybrid.private_app_subnet_ids
  alb_security_group_id  = module.network_hybrid.alb_security_group_id
  app_security_group_id  = module.network_hybrid.app_security_group_id
  kms_key_arn            = aws_kms_key.main.arn
  acm_certificate_arn    = var.acm_certificate_arn
  access_logs_bucket_id  = module.data_rds_s3.access_logs_bucket_id
  assets_bucket_arn      = module.data_rds_s3.assets_bucket_arn
  instance_type          = var.app_instance_type
  min_size               = var.asg_min_size
  max_size               = var.asg_max_size
  desired_capacity       = var.asg_desired_capacity
}

module "dns_route53" {
  source = "./modules/dns_route53"

  project_name = var.project_name
  environment  = var.environment
  domain_name  = var.domain_name
  alb_dns_name = module.compute_alb.alb_dns_name
  alb_zone_id  = module.compute_alb.alb_zone_id
}
