output "id" {
  value = azurerm_storage_account.website.id
}

output "web_endpoint" {
  value = azurerm_storage_account.website.primary_web_endpoint
}

output "web_host" {
  value = azurerm_storage_account.website.primary_web_host
}