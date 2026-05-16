resource "azurerm_resource_group" "platform" { 
  name     = var.resource_group 
  location = var.location 
} 
 
resource "azurerm_virtual_network" "platform" { 
  name                = "gac-platform-vnet" 
  address_space       = ["10.0.0.0/8"] 
  location            = azurerm_resource_group.platform.location 
  resource_group_name = azurerm_resource_group.platform.name 
} 
 
resource "azurerm_subnet" "aks" { 
  name                 = "aks-subnet" 
  resource_group_name  = azurerm_resource_group.platform.name 
  virtual_network_name = azurerm_virtual_network.platform.name 
  address_prefixes     = ["10.1.0.0/16"] 
}