
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
}

# Create Azure Resource Group
resource "azurerm_resource_group" "demo" {
  name     = var.resource_group_name
  location = var.location

  tags = local.common_tags
}

# Retrieve current Azure subscription information
data "azurerm_subscription" "current" {}
