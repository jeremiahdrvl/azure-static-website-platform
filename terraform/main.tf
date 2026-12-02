module "resource-group" {
  source   = "./modules/resource-group"
  name     = "rg-static-prod"
  location = "East US"
}

module "storage" {
  source               = "./modules/storage-account"
  storage_account_name = "jdstaticwebsite"
  resource_group_name  = module.resource-group.name
  location             = module.resource-group.location
}

module "monitoring" {
  source               = "./modules/monitoring"
  resource_group_name  = module.resource-group.name
  location             = module.resource-group.location
  storage_account_id   = module.storage.id
  frontdoor_profile_id = module.frontdoor.profile_id
}

module "frontdoor" {
  source              = "./modules/frontdoor"
  resource_group_name = module.resource-group.name
  storage_web_host    = module.storage.web_host
}