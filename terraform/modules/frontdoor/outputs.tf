output "profile_id" {
  value = azurerm_cdn_frontdoor_profile.main.id
}

output "enpoint_hostname" {
  value = azurerm_cdn_frontdoor_endpoint.main.host_name
}

output "endpoint_id" {
  value = azurerm_cdn_frontdoor_endpoint.main.id
}