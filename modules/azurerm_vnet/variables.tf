variable "vnets" {
  type = map(object({
    address_space = list(string)
    subnets = map(object({
      address_prefix = string
    }))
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
