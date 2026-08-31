terraform {
  required_providers {
    azurerm = {

      source  = "hashicorp/azurerm"
      version = "5.1.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "devopsb43rg1"
    storage_account_name = "devsecopsb43devtfstore"
    container_name       = "tfstate"
    key                  = "teffafrom.state"

  }
  
}

provider "azurerm" {
  features {
    # Configuration options
  }
}
