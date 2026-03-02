variable "location" {
  description = "The location for resources"
  type        = string
}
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


variable "subscription_id" {
  description = "The subscription ID"
  type        = string
}
