
# Frontend Network Security Group

resource "azurerm_network_security_group" "frontend" {
  name                = "nsg-frontend"
  location            = azurerm_resource_group.demo.location
  resource_group_name = azurerm_resource_group.demo.name

  tags = local.common_tags
}

# Backend Network Security Group

resource "azurerm_network_security_group" "backend" {
  name                = "nsg-backend"
  location            = azurerm_resource_group.demo.location
  resource_group_name = azurerm_resource_group.demo.name

  tags = local.common_tags
}


# Allow HTTP traffic to frontend

resource "azurerm_network_security_rule" "frontend_http" {
  name      = "Allow-HTTP"
  priority  = 100
  direction = "Inbound"
  access    = "Allow"
  protocol  = "Tcp"

  source_port_range      = "*"
  destination_port_range = "80"

  source_address_prefix      = "Internet"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.demo.name
  network_security_group_name = azurerm_network_security_group.frontend.name
}

# Allow HTTPS traffic to frontend

resource "azurerm_network_security_rule" "frontend_https" {
  name      = "Allow-HTTPS"
  priority  = 110
  direction = "Inbound"
  access    = "Allow"
  protocol  = "Tcp"

  source_port_range      = "*"
  destination_port_range = "443"

  source_address_prefix      = "Internet"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.demo.name
  network_security_group_name = azurerm_network_security_group.frontend.name
}


# Allow traffic from frontend subnet to backend

resource "azurerm_network_security_rule" "backend_from_frontend" {
  name      = "Allow-Frontend-8080"
  priority  = 100
  direction = "Inbound"
  access    = "Allow"
  protocol  = "Tcp"

  source_port_range      = "*"
  destination_port_range = "8080"

  source_address_prefix      = var.frontend_subnet_prefix
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.demo.name
  network_security_group_name = azurerm_network_security_group.backend.name
}

# Deny all other inbound traffic to backend

resource "azurerm_network_security_rule" "backend_deny_all" {
  name      = "Deny-Other-Inbound"
  priority  = 4096
  direction = "Inbound"
  access    = "Deny"
  protocol  = "*"

  source_port_range      = "*"
  destination_port_range = "*"

  source_address_prefix      = "*"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.demo.name
  network_security_group_name = azurerm_network_security_group.backend.name
}


# Associate frontend NSG with frontend subnet

resource "azurerm_subnet_network_security_group_association" "frontend" {
  subnet_id = azurerm_subnet.frontend.id

  network_security_group_id = azurerm_network_security_group.frontend.id
}

# Associate backend NSG with backend subnet

resource "azurerm_subnet_network_security_group_association" "backend" {
  subnet_id = azurerm_subnet.backend.id

  network_security_group_id = azurerm_network_security_group.backend.id
}
