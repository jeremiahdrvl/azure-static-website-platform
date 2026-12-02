output "website_url" {
  value = module.storage.web_endpoint
}

output "frontdoor_url" {
  value = module.frontdoor.enpoint_hostname
}