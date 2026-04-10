terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "4.67.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "ccb93500-4938-4625-8dfe-1ec3bb8a8721"
}
