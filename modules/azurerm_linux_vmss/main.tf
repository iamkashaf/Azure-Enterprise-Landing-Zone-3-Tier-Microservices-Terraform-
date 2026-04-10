resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = var.virtual_machine_scale_set_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  instances           = var.instance_count
  upgrade_mode        = "Automatic"
  tags                = var.tags

  admin_username = var.admin_username
  admin_password = data.azurerm_key_vault_secret.vm_admin_secret.value

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  network_interface {
    name    = "${var.virtual_machine_scale_set_name}-nic"
    primary = true

    ip_configuration {
      name      = "internal"
      subnet_id = var.subnet_id
      load_balancer_backend_address_pool_ids = var.backend_pool_ids
    }
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

}
