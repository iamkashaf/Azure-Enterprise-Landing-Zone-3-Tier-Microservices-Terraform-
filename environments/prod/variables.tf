#############################################
# LOCATION
#############################################

variable "location" {
  type    = string
  default = "Central India"
}

#############################################
# HUB VNET
#############################################

variable "hub_vnet" {
  type = map(object({
    address_space = list(string)
    subnets = map(object({
      address_prefix = string
    }))
  }))
}

#############################################
# SPOKE VNET
#############################################

variable "spoke_vnet" {
  type = map(object({
    address_space = list(string)
    subnets = map(object({
      address_prefix = string
    }))
  }))
}



#############################################
# NSG RULES (Dynamic Block)
#############################################

variable "nsg_rules" {
  type = list(object({
    name      = string
    priority  = number
    direction = string
    access    = string
    protocol  = string
    port      = string
  }))
}

variable "tags" {
  type = map(string)
}

variable "vm_admin_password" {
  description = "Admin password for VMSS and SQL"
  type        = string
  sensitive   = true
}