variable "key_vault_name" {
  type = string
}

variable "secret_name" {
  type = string
}

variable "secret_value" {
  type = string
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