output "aks_cluster_id" {
  value       = azurerm_kubernetes_cluster.aks.id
  description = "AKS cluster ID"
}

output "aks_cluster_name" {
  value       = azurerm_kubernetes_cluster.aks.name
  description = "AKS cluster name"
}

output "kube_config" {
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true
  description = "Kubernetes config"
}

output "kubelet_identity_id" {
  value       = azurerm_kubernetes_cluster.aks.kubelet_identity[0].user_assigned_identity_id
  description = "Kubelet identity ID"
}
