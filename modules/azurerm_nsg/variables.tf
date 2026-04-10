variable "network_security_group_name" {
  type = string
}

variable "security_rules" {
  type = list(object({
    name      = string
    priority  = number
    direction = string
    access    = string
    protocol  = string
    port      = string
  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}


variable "tags" {
  type = map(string)
}

variable "subnet_ids_for_association" {
  type        = map(string)
  description = "Map of subnet names to subnet IDs for NSG association"
  default     = {}
}
