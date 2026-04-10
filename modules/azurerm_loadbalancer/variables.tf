variable "public_ip_name" { type = string }
variable "load_balancer_name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "tags" {
  type = map(string)
}
