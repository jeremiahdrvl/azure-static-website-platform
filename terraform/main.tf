resource "azurerm_resource_group" "main" {

  name = "rg-static-prod"

  location = "East US"

}

resource "azurerm_storage_account" "website" {

  name = "jdstaticwebsite"

  resource_group_name = azurerm_resource_group.main.name

  location = azurerm_resource_group.main.location

  account_tier = "Standard"

  account_replication_type = "LRS"

  static_website {

    index_document = "index.html"

    error_404_document = "404.html"

  }
}

output "website_url" {

  value = azurerm_storage_account.website.primary_web_endpoint

}

resource "azurerm_cdn_frontdoor_profile" "main" {
  name                = "frontdoorprofile"
  resource_group_name = azurerm_resource_group.main.name
  sku_name            = "Standard_AzureFrontDoor"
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
  host_name                      = azurerm_storage_account.website.primary_web_host
  http_port                      = 80
  https_port                     = 443
  origin_host_header             = azurerm_storage_account.website.primary_web_host
  priority                       = 1
  weight                         = 1000
  certificate_name_check_enabled = true
}

resource "azurerm_cdn_frontdoor_endpoint" "main" {
  name                     = "jdfd-website-endpoint"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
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

resource "azurerm_log_analytics_workspace" "main" {
  name                = "Project-Logs-Workspace"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "PerGB2018"
  retention_in_days   = "30"
}

output "frontdoor_url" {
  value = azurerm_cdn_frontdoor_endpoint.main.host_name
}

resource "azurerm_monitor_diagnostic_setting" "storage" {
  name                       = "storage-diagnostics"
  target_resource_id         = azurerm_storage_account.website.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id
  metric {
    category = "Transaction"
    enabled  = true
  }
}

resource "azurerm_monitor_diagnostic_setting" "frontdoor" {
  name                       = "frontdoor-diagnostics"
  target_resource_id         = azurerm_cdn_frontdoor_profile.main.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id
  enabled_log { category = "FrontDoorAccessLog" }
  enabled_log { category = "FrontDoorWebApplicationFirewallLog" }
  enabled_log { category = "FrontDoorHealthProbeLog" }

}

resource "azurerm_monitor_action_group" "main" {
  name                = "website-action-group"
  resource_group_name = azurerm_resource_group.main.name
  short_name          = "alerts"
}

resource "azurerm_monitor_metric_alert" "storage_availablity" {
  name                = "storage-availability-alert"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_storage_account.website.id]
  description         = "Storage availability is below acceptable threshold."
  severity            = "2"
  frequency           = "PT5M"
  window_size         = "PT15M"

  criteria {
    metric_namespace = "Microsoft.Storage/storageAccounts"
    metric_name      = "Availability"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 99
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

resource "azurerm_monitor_metric_alert" "frontdoor_latency" {
  name                = "frontdoor-latency-alert"
  resource_group_name = azurerm_resource_group.main.name
  scopes              = [azurerm_cdn_frontdoor_profile.main.id]
  description         = "Front Door latency exceeds threshold"
  severity            = "3"
  frequency           = "PT5M"
  window_size         = "PT15M"

  criteria {
    metric_namespace = "Microsoft.Cdn/profiles"
    metric_name      = "TotalLatency"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 500
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}
