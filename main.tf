module "network" {
  source              = "./modules/networking"
  region              = var.region
  vpccidr_range       = var.vpccidr_range
  vpcnetname          = var.vpcnetname
  vpcsubnetname       = var.vpcsubnetname
  vpcsource_range     = var.vpcsource_range
  vpcnetruleallow_ssh = var.vpcnetruleallow_ssh
}
