resource "azurerm_kubernetes_cluster" "platform" {
  name                = var.cluster_name
  location            = azurerm_resource_group.platform.location
  resource_group_name = azurerm_resource_group.platform.name
  dns_prefix          = "gac-platform"
  kubernetes_version  = "1.35.4"

  default_node_pool {
    name                 = "system"
    node_count           = 1
    vm_size              = "Standard_D2s_v3"
    vnet_subnet_id       = azurerm_subnet.aks.id
    orchestrator_version = "1.35.4"
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "apps" {
  name                  = "apps"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.platform.id
  vm_size               = "Standard_D2s_v3"
  node_count            = 1
  vnet_subnet_id        = azurerm_subnet.aks.id
  orchestrator_version  = "1.35.4"

  node_labels = {
    "workload" = "apps"
  }
}