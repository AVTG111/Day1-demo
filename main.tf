terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.34.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}
features {
  
}
}

  location = var.location


resource "azurerm_app_service_plan" "asp" {
  name                = "nodejs-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku {
    tier = "Basic"
    size = "B1"
  }
  os_type = "Linux"
}

resource "azurerm_linux_web_app" "webapp" {
  name                = "nodejs-webapp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_app_service_plan.asp.id

  site_config {
   linux_fx_version = "DOCKER|${var.docker_image_url}"
  }

    app_settings = {
  "WEBSITES_PORT"                = "3000"
  "DOCKER_REGISTRY_SERVER_URL"  = var.docker_registry_url
  "DOCKER_REGISTRY_SERVER_USERNAME" = var.docker_registry_username
  "DOCKER_REGISTRY_SERVER_PASSWORD" = var.docker_registry_password
}


  }
}

resource "azurerm_virtual_network" "vnet1" {
  name                = var.vnet1_name
  resource_group_name = azurerm_resource_group.trg.name
  address_space       = ["10.0.1.0/24"]
  location            = azurerm_resource_group.trg.location
}

resource "azurerm_virtual_network" "vnet2" {
  name                = var.vnet2_name
  resource_group_name = azurerm_resource_group.trg.name
  address_space       = ["10.0.2.0/24"]
  location            = azurerm_resource_group.trg.location
}

resource "azurerm_virtual_network_peering" "peer1to2" {
  name                      = "peer1to2"
  resource_group_name       = azurerm_resource_group.trg.name
  virtual_network_name      = azurerm_virtual_network.vnet1.name
  remote_virtual_network_id = azurerm_virtual_network.vnet2.id
  allow_forwarded_traffic   = true
}

resource "azurerm_virtual_network_peering" "peer2to1" {
  name                      = "peer2to1"
  resource_group_name       = azurerm_resource_group.trg.name
  virtual_network_name      = azurerm_virtual_network.vnet2.name
  remote_virtual_network_id = azurerm_virtual_network.vnet1.id
  allow_forwarded_traffic   = true
}

