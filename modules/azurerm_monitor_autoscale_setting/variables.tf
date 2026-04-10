variable "autoscale_name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "target_resource_id" { type = string }

variable "default_capacity" { type = number }
variable "min_capacity" { type = number }
variable "max_capacity" { type = number }