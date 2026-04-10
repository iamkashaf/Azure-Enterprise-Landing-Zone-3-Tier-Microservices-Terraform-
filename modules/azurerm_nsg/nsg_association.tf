# Associate NSG with subnets
resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  for_each = var.subnet_ids_for_association

  subnet_id                 = each.value
  network_security_group_id = azurerm_network_security_group.nsg.id
}
