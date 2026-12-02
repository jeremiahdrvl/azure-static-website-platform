resource "azurerm_cdn_frontdoor_profile" "main" {
  name                = "frontdoorprofile"
  resource_group_name = var.resource_group_name
  sku_name            = "Standard_AzureFrontDoor"
}

resource "azurerm_cdn_frontdoor_endpoint" "main" {
  name                     = "jdfd-website-endpoint"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
}

resource "azurerm_cdn_frontdoor_origin_group" "main" {
  name                     = "storage-origin-group"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
  load_balancing {}
}

resource "azurerm_cdn_frontdoor_origin" "website" {
  name                           = "storage-origin"
  cdn_frontdoor_origin_group_id  = azurerm_cdn_frontdoor_origin_group.main.id
  enabled                        = "true"
  host_name                      = var.storage_web_host
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = var.storage_web_host
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

resource "azurerm_cdn_frontdoor_route" "website" {
  name                          = "website-name"
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.main.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.main.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.website.id]
  enabled                       = "true"
  forwarding_protocol           = "HttpsOnly"
  https_redirect_enabled        = "true"
  patterns_to_match             = ["/*"]
  supported_protocols = [
    "Http",
    "Https"
  ]
  link_to_default_domain = "true"
}