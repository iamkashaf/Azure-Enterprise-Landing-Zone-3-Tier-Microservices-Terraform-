variable "cluster_name" {
  type        = string
  description = "AKS cluster name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix for AKS cluster"
}

variable "node_pool_vm_size" {
  type        = string
  description = "VM size for node pool"
  default     = "Standard_B2s"
}

variable "node_pool_count" {
  type        = number
  description = "Initial number of nodes"
  default     = 2
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version"
  default     = "1.27"
}

variable "vnet_subnet_id" {
  type        = string
  description = "Subnet ID for AKS nodes"
}

variable "tags" {
  type        = map(string)
  description = "Tags for resources"
}
