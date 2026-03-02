# Variables
# =====================================
variable "activate_acr" {
  description = "Toggle to enable or disable the Azure Container Registry (ACR)"
  type        = bool
  default     = false
}

variable "acr_name" {
  description = "Base name for the Azure Container Registry"
  type        = string
  default     = "exampleacr"
}

variable "location" {
  description = "The location where resources should be deployed"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group to deploy resources into"
  type        = string
}

variable "acr_sku" {
  description = "The SKU of the Azure Container Registry"
  type        = string
  default     = "Basic" # Options: 'Basic', 'Standard', 'Premium'
}

variable "acr_admin_enabled" {
  description = "Set to true to enable admin access to the Azure Container Registry"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}


# Definition
# =====================================
resource "azurerm_container_registry" "acr" {
  count                = var.activate_acr ? 1 : 0 # Deploy only if active
  name                 = var.acr_name
  location             = var.location
  resource_group_name  = var.resource_group_name
  sku                  = var.acr_sku   # Options: 'Basic', 'Standard', 'Premium'
  admin_enabled        = var.acr_admin_enabled

  tags = var.tags
}


# output
# =====================================
# Output for ACR login server
output "acr_login_server" {
  value = var.activate_acr && length(azurerm_container_registry.acr) > 0
    ? azurerm_container_registry.acr[0].login_server
    : null
}

# Output for ACR admin username
output "acr_admin_username" {
  value = var.activate_acr && length(azurerm_container_registry.acr) > 0
    ? azurerm_container_registry.acr[0].admin_username
    : null
  description = "Admin username for the Azure Container Registry"
}

# Output for ACR admin password
output "acr_admin_password" {
  value = var.activate_acr && length(azurerm_container_registry.acr) > 0
    ? azurerm_container_registry.acr[0].admin_password
    : null
  sensitive   = true
  description = "Admin password for the Azure Container Registry"
}
