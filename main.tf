terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.69.0"
    }
  }
}

provider "azurerm" {
  features {

  }

}

resource "azurerm_resource_group" "rh" {
  for_each = var.rg_name

  name     = each.value.name
  location = each.value.location

}