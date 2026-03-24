module "network" {
  source             = "./modules/networking"
  region             = var.region
  vpc_cidr_range     = var.vpc_cidr_range
  vpc_name           = var.vpc_name
  vpc_subnet_name    = var.vpc_subnet_name
  vpc_source_range   = var.vpc_source_range
  vpc_rule_allow_ssh = var.vpc_rule_allow_ssh
}
