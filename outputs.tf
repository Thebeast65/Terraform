
output "resource_group_name" {
  description = "Created Resource Group name"
  value       = azurerm_resource_group.demo.name
}

output "resource_group_location" {
  description = "Resource Group location"
  value       = azurerm_resource_group.demo.location
}

output "resource_group_id" {
  description = "Resource Group ID"
  value       = azurerm_resource_group.demo.id
}

output "subscription_name" {
  description = "Current Azure subscription name"
  value       = data.azurerm_subscription.current.display_name
}

output "subscription_id" {
  description = "Current Azure subscription ID"
  value       = data.azurerm_subscription.current.subscription_id
}

output "resource_tags" {
  description = "Resource Group tags"
  value       = azurerm_resource_group.demo.tags
}


output "vnet_name" {
  description = "Azure Virtual Network name"
  value       = azurerm_virtual_network.main.name
}

output "vnet_id" {
  description = "Azure Virtual Network ID"
  value       = azurerm_virtual_network.main.id
}

output "vnet_address_space" {
  description = "VNet address space"
  value       = azurerm_virtual_network.main.address_space
}

output "frontend_subnet_id" {
  description = "Frontend subnet ID"
  value       = azurerm_subnet.frontend.id
}

output "backend_subnet_id" {
  description = "Backend subnet ID"
  value       = azurerm_subnet.backend.id
}


output "frontend_nsg_id" {
  description = "Frontend NSG ID"
  value       = azurerm_network_security_group.frontend.id
}

output "backend_nsg_id" {
  description = "Backend NSG ID"
  value       = azurerm_network_security_group.backend.id
}

output "frontend_nsg_name" {
  description = "Frontend NSG name"
  value       = azurerm_network_security_group.frontend.name
}

output "backend_nsg_name" {
  description = "Backend NSG name"
  value       = azurerm_network_security_group.backend.name
}
