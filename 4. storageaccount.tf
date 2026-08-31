
resource "azurerm_storage_account" "devsecopsb43devtfstore" {
  name                     = "devsecopsb43devtfstore"
  resource_group_name      = azurerm_resource_group.devopsb43rg1.name
  location                 = azurerm_resource_group.devopsb43rg1.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "Dev"
  }
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.devsecopsb43devtfstore.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "demodata" {
  name                  = "demodata"
  storage_account_id    = azurerm_storage_account.devsecopsb43devtfstore.id
  container_access_type = "private"
}