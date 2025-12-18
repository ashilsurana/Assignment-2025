module "rgs" {
  source = "../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "network" {
  depends_on = [module.rgs]
  source     = "../modules/azurerm_networking"
  networking = var.networking
}

module "public_ips" {
  depends_on = [module.network, module.rgs]
  source     = "../modules/azurerm_public_ip"
  pip        = var.pip
}


module "vms" {
  depends_on = [module.public_ips, module.network]
  source     = "../modules/azurerm_compute"
  vms        = var.vms

}
