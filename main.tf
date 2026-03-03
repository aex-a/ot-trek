module "network" {
  source                    = "./modules/networking"
  region_0                  = var.region_0
  vpc_0_cidr_range_0        = var.vpc_0_cidr_range_0
  vpc_0_netname             = var.vpc_0_netname
  vpc_0_subnet_0_name       = var.vpc_0_subnet_0_name
  vpc_0_source_range_0      = var.vpc_0_source_range_0
  vpc_0_netrule_0_allow-ssh = var.vpc_0_netrule_0_allow-ssh
}
