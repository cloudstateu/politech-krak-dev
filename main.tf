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

resource "azurerm_container_group" "public" {
  name                = format("public-container-%s-%s-%s", var.product, var.environment, var.location_abbreviation)
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  ip_address_type     = "Public"
  os_type             = "Linux"

  image_registry_credential {
    username = var.acr_admin_username
    password = var.acr_admin_password
    server   = var.acr_login_server
  }

  container {
    name   = "container"
    image  = "acrpolitechkrakdevweu001.azurecr.io/hello-go:latest"
    cpu    = "1"
    memory = "1.5"

    ports {
      port     = 8080
      protocol = "TCP"
    }
  }
}
