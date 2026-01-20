terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {
    
  }
#   subscription_id = "${var.subscription_id}"
subscription_id = "50d8ff45-3553-4f39-86f0-e6922b834294"
}