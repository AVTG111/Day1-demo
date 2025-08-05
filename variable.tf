variable "resource_group_name" {
  description = "Name of the resource group"
  default     = "tgresources"
}

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "client_id" {
  description = "Azure Service Principal Client ID"
  type        = string
}

variable "client_secret" {
  description = "Azure Service Principal Client Secret"
  type        = string
  sensitive   = true
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "location" {
  description = "Azure region for resource deployment"
  type        = string
}

variable "vnet1_name" {
  description = "Name of the first virtual network"
  type        = string
}

variable "vnet2_name" {
  description = "Name of the second virtual network"
  type        = string
}

variable "docker_image_url" {
  description = "Docker image to be deployed (format: registry/image:tag)"
  type        = string
}

variable "docker_registry_url" {
  description = "Docker Registry Server URL"
  type        = string
}

variable "docker_registry_username" {
  description = "Docker Registry Username"
  type        = string
}

variable "docker_registry_password" {
  description = "Docker Registry Password"
  type        = string
  sensitive   = true
}
