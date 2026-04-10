resource "azurerm_virtual_network" "vnet" {
  for_each            = var.vnets
  name                = each.key
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = each.value.address_space
  tags                = var.tags
}

resource "azurerm_subnet" "subnet" {

  for_each = {
    for item in flatten([
      for vnet_name, vnet in var.vnets : [
        for subnet_name, subnet in vnet.subnets : {
          key            = "${vnet_name}-${subnet_name}"
          vnet_name      = vnet_name
          subnet_name    = subnet_name
          address_prefix = subnet.address_prefix
        }
      ]
    ]) : item.key => item
  }

  name                 = each.value.subnet_name
  resource_group_name  = var.resource_group_name

  # ✅ FIX 1: Proper reference to VNet
  virtual_network_name = azurerm_virtual_network.vnet[each.value.vnet_name].name

  address_prefixes     = [each.value.address_prefix]

  # # ✅ FIX 2: Force dependency
  # depends_on = [
  #   azurerm_virtual_network.vnet
  # ]
}