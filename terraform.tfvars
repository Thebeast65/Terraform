subscription_id     = "96a9e079-d3d2-4bc9-a050-f068e5420b8d"
resource_group_name = "rg-terraform-learning"
location            = "Central India"
environment         = "dev"
project_name        = "terraform-learning"

vnet_name          = "vnet-terraform-dev"
vnet_address_space = ["10.0.0.0/16"]

frontend_subnet_name   = "snet-frontend"
frontend_subnet_prefix = "10.0.1.0/24"

backend_subnet_name   = "snet-backend"
backend_subnet_prefix = "10.0.2.0/24"
