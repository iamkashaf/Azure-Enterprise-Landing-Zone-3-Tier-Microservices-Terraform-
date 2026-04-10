variable "virtual_machine_scale_set_name" { 
    type = string
    description = "The name of the virtual machine scale set"
    }
variable "resource_group_name" { 
    type = string 
    description = "The name of the resource group"
    }
variable "location" { 
    type = string 
    description = "The location of the virtual machine scale set"   
    }
variable "subnet_id" { 
    type = string 
    description = "The ID of the subnet where the virtual machine scale set will be deployed"
    }
variable "admin_username" { 
    type = string 
    description = "The admin username for the virtual machine scale set"
    }
variable "sku" { 
    type = string 
    description = "The SKU of the virtual machine scale set"
    }
variable "instance_count" { 
    type = number 
    description = "The number of instances in the virtual machine scale set"
    }
variable "secret_name" {
  type = string
}

variable "key_vault_id" {
  type = string
}
variable "backend_pool_ids" {
  type = list(string)
  default = []
}

variable "tags" {
  type = map(string)
}
