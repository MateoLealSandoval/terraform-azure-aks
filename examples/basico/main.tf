terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "this" {
  name     = "rg-aks-demo"
  location = "eastus2"
}

resource "azurerm_virtual_network" "this" {
  name                = "vnet-aks-demo"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = ["10.20.0.0/16"]
}

resource "azurerm_subnet" "nodes" {
  name                 = "snet-nodes"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.0.0/20"]
}

module "aks" {
  source = "../../modules/aks"

  name                = "aks-demo"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  subnet_id           = azurerm_subnet.nodes.id

  user_node_pools = {
    apps = {
      vm_size   = "Standard_D4s_v5"
      min_count = 2
      max_count = 6
      zones     = ["1", "2", "3"]
      labels    = { workload = "apps" }
    }
  }

  tags = { entorno = "demo", gestionado-por = "terraform" }
}

output "oidc_issuer_url" {
  value = module.aks.oidc_issuer_url
}
