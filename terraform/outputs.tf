# Useful outputs for operators and automation.
output "resource_group_name" {
  description = "Resource Group created for the platform stack."
  value       = azurerm_resource_group.this.name
}

output "vnet_name" {
  description = "Virtual Network name."
  value       = azurerm_virtual_network.this.name
}

output "subnet_id" {
  description = "Subnet ID used by AKS."
  value       = azurerm_subnet.aks.id
}

output "acr_login_server" {
  description = "ACR login server used in the container image reference."
  value       = azurerm_container_registry.this.login_server
}

output "aks_cluster_name" {
  description = "AKS cluster name."
  value       = azurerm_kubernetes_cluster.this.name
}

output "key_vault_uri" {
  description = "Key Vault URI for application secrets."
  value       = azurerm_key_vault.this.vault_uri
}
