
variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "terraform-learning"
}


variable "vnet_name" {
  description = "Name of Azure Virtual Network"
  type        = string
  default     = "vnet-terraform-dev"
}

variable "vnet_address_space" {
  description = "Address space of the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "frontend_subnet_name" {
  description = "Frontend subnet name"
  type        = string
  default     = "snet-frontend"
}

variable "frontend_subnet_prefix" {
  description = "Frontend subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "backend_subnet_name" {
  description = "Backend subnet name"
  type        = string
  default     = "snet-backend"
}

variable "backend_subnet_prefix" {
  description = "Backend subnet CIDR"
  type        = string
  default     = "10.0.2.0/24"
}
