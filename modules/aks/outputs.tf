output "id" {
  description = "ID del clúster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "Nombre del clúster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "oidc_issuer_url" {
  description = "URL del emisor OIDC (para Workload Identity)."
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}

output "kubelet_identity_object_id" {
  description = "Identidad del kubelet, útil para dar acceso a un registro de contenedores."
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}
