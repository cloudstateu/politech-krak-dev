output "acr_login_server" {
  value = azurerm_container_registry.main.login_server
}

output "acr_admin_username" {
  value = azurerm_container_registry.main.admin_username
}

output "app_url" {
  value = azurerm_container_group.public.fqdn
}

output "app_ip" {
  value = azurerm_container_group.public.ip_address
}