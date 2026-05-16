output "aks_name" {
  value = azurerm_kubernetes_cluster.platform.name
}

output "resource_group" {
  value = azurerm_resource_group.platform.name
}

output "acr_login_server" {
  value = azurerm_container_registry.platform.login_server
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.platform.kube_config_raw
  sensitive = true
}