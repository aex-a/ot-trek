module "network" {
  source              = "./modules/networking"
  region              = var.region
  vpc_0_cidr_range    = var.vpc_0_cidr_range
  vpc_0_netname       = var.vpc_0_netname
  vpc_0_subnet_0_name = var.vpc_0_subnet_0_name
  source_range        = var.source_range
}
