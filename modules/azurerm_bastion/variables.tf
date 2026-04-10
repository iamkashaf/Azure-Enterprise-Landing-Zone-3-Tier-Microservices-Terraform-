variable "bastion_host_name" { 
  type = string 
  description = "Name of the Azure Bastion Host"
  }
variable "bastion_public_ip_name" { 
  type = string 
  description = "Name of the public IP for Azure Bastion Host"
  }
variable "subnet_id" { 
  type = string 
  description = "ID of the subnet where Azure Bastion Host will be deployed"
  }
variable "resource_group_name" { 
  type = string 
  description = "Name of the resource group where Azure Bastion Host will be deployed"
  }
variable "location" { 
  type = string 
  description = "Azure region where Azure Bastion Host will be deployed"
  }
  variable "tags" {
    type = map(string)
  }