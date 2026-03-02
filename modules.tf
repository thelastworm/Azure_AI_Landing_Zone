

locals {
  acr_config = {
    count               = var.activate_acr ? 1 : 0
    name                = var.acr_name
    location            = var.location
    resource_group_name = var.resource_group_name
    sku                 = var.acr_sku
    admin_enabled       = var.acr_admin_enabled
    tags                = var.tags
  }
}

# module "acr" {
#   source              = "./modules/registry"
#   count               = local.acr_config.count
#   name                = local.acr_config.name
#   location            = local.acr_config.location
#   resource_group_name = local.acr_config.resource_group_name
#   sku                 = local.acr_config.sku
#   admin_enabled       = local.acr_config.admin_enabled
#   tags                = local.acr_config.tags
# }
#
