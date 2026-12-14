
# Create Azure Virtual Network

resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  location            = azurerm_resource_group.demo.location
  resource_group_name = azurerm_resource_group.demo.name

  address_space = var.vnet_address_space

  tags = local.common_tags
}

# Create Frontend Subnet

resource "azurerm_subnet" "frontend" {
  name                 = var.frontend_subnet_name
  resource_group_name  = azurerm_resource_group.demo.name
  virtual_network_name = azurerm_virtual_network.main.name

  address_prefixes = [var.frontend_subnet_prefix]
}

# Create Backend Subnet

resource "azurerm_subnet" "backend" {
  name                 = var.backend_subnet_name
  resource_group_name  = azurerm_resource_group.demo.name
  virtual_network_name = azurerm_virtual_network.main.name

  address_prefixes = [var.backend_subnet_prefix]
}
