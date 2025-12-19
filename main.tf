resource "azurerm_resource_group" "main" {
  name     = local.resource_group_name
  location = var.location

  tags = local.tags
}

resource "azurerm_container_registry" "main" {
  name                = replace(format("acr%s%s%s001", var.product, var.environment, var.location_abbreviation), "-", "")
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = true
}
