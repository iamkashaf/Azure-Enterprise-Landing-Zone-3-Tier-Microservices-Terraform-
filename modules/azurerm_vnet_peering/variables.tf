variable "hub_vnet_id" {
  type        = string
  description = "ID of the hub virtual network"
}
variable "spoke_vnet_id" {
  type        = string
  description = "ID of the spoke virtual network"
}
variable "hub_vnet_name" { 
    type = string 
    description = "Name of the hub virtual network"
}
variable "spoke_vnet_name" { 
  type = string 
  description = "Name of the spoke virtual network"
}
variable "hub_resource_group_name" { 
  type = string 
  description = "Name of the hub resource group"
}
variable "spoke_resource_group_name" { 
  type = string 
  description = "Name of the spoke resource group"
}
variable "hub_to_spoke_peering_name" { 
  type = string 
  description = "Name of the peering from hub to spoke"
}
variable "spoke_to_hub_peering_name" { 
  type = string 
  description = "Name of the peering from spoke to hub"
}
