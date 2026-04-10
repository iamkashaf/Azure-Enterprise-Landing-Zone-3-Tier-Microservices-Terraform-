#############################################
# DEV RESOURCE GROUPS
#############################################

module "dev_hub_resource_group" {
  source              = "../../modules/azurerm_resource_group"
  resource_group_name = "dev-hub-rg"
  location            = var.location
  tags                = var.tags
}

module "dev_spoke_resource_group" {
  source              = "../../modules/azurerm_resource_group"
  resource_group_name = "dev-spoke-rg"
  location            = var.location
  tags                = var.tags
}

#############################################
# DEV HUB VNET
#############################################

module "dev_hub_vnet" {
  source              = "../../modules/azurerm_vnet"
  vnets               = var.hub_vnet
  resource_group_name = module.dev_hub_resource_group.name
  location            = var.location
  tags                = var.tags
}

#############################################
# DEV SPOKE VNET
#############################################

module "dev_spoke_vnet" {
  source              = "../../modules/azurerm_vnet"
  vnets               = var.spoke_vnet
  resource_group_name = module.dev_spoke_resource_group.name
  location            = var.location
  tags                = var.tags
}

#############################################
# DEV VNET PEERING
#############################################

module "dev_vnet_peering" {
  source                    = "../../modules/azurerm_vnet_peering"
  hub_vnet_id               = module.dev_hub_vnet.vnet_ids["dev-hub-vnet"]
  spoke_vnet_id             = module.dev_spoke_vnet.vnet_ids["dev-spoke-vnet"]
  hub_vnet_name             = "dev-hub-vnet"
  spoke_vnet_name           = "dev-spoke-vnet"
  hub_resource_group_name   = module.dev_hub_resource_group.name
  spoke_resource_group_name = module.dev_spoke_resource_group.name
  hub_to_spoke_peering_name = "dev-hub-to-spoke-peer"
  spoke_to_hub_peering_name = "dev-spoke-to-hub-peer"
}

#############################################
# DEV BASTION (HUB)
#############################################

module "dev_bastion" {
  source                 = "../../modules/azurerm_bastion"
  bastion_host_name      = "dev-hub-bastion"
  bastion_public_ip_name = "dev-hub-bastion-pip"
  subnet_id              = module.dev_hub_vnet.subnet_ids["AzureBastionSubnet"]
  resource_group_name    = module.dev_hub_resource_group.name
  location               = var.location
  tags                   = var.tags
}

#############################################
# DEV KEY VAULT (COMMENTED - Not needed with AKS)
#############################################

# module "dev_key_vault" {
#   source              = "../../modules/azurerm_keyvault"
#   key_vault_name      = "dev-hub-kv"
#   secret_name         = "dev-vm-admin-password"
#   secret_value        = var.vm_admin_password
#   resource_group_name = module.dev_hub_resource_group.name
#   location            = var.location
#   tags                = var.tags
# }

#############################################
# DEV NSG (Dynamic Rules)
#############################################

module "dev_spoke_nsg" {
  source                      = "../../modules/azurerm_nsg"
  network_security_group_name = "dev-spoke-nsg"
  security_rules              = var.nsg_rules
  resource_group_name         = module.dev_spoke_resource_group.name
  location                    = var.location
  tags                        = var.tags
  
  # Associate NSG with subnets
  subnet_ids_for_association = {
    "frontend" = module.dev_spoke_vnet.subnet_ids["frontend"]
    "backend"  = module.dev_spoke_vnet.subnet_ids["backend"]
    "database" = module.dev_spoke_vnet.subnet_ids["database"]
  }
}

#############################################
# DEV LOAD BALANCER (COMMENTED - Using AKS instead)
#############################################

# module "dev_frontend_load_balancer" {
#   source              = "../../modules/azurerm_loadbalancer"
#   public_ip_name      = "dev-frontend-lb-pip"
#   load_balancer_name  = "dev-frontend-lb"
#   resource_group_name = module.dev_spoke_resource_group.name
#   location            = var.location
#   tags                = var.tags
# }

#############################################
# DEV FRONTEND VMSS (COMMENTED - Using AKS instead)
#############################################

# module "dev_frontend_vmss" {
#   source                         = "../../modules/azurerm_linux_vmss"
#   virtual_machine_scale_set_name = "dev-frontend-vmss"
#   resource_group_name            = module.dev_spoke_resource_group.name
#   location                       = var.location
#   subnet_id                      = module.dev_spoke_vnet.subnet_ids["frontend"]
#   admin_username                 = "azureuser"
#   sku                            = "Standard_B2s"
#   instance_count                 = 2
#
#   secret_name  = "dev-vm-admin-password"
#   key_vault_id = module.dev_key_vault.key_vault_id
#   backend_pool_ids = [module.dev_frontend_load_balancer.backend_pool_id]
#
#   tags                = var.tags
# }

#############################################
# DEV FRONTEND VMSS Autoscale (COMMENTED - Using AKS instead)
#############################################

# module "dev_frontend_vmss_autoscale" {
#   source              = "../../modules/azurerm_monitor_autoscale_setting"
#   autoscale_name      = "dev-frontend-autoscale"
#   resource_group_name = module.dev_spoke_resource_group.name
#   location            = var.location
#   target_resource_id  = module.dev_frontend_vmss.vmss_id
#
#   default_capacity = 2
#   min_capacity     = 2
#   max_capacity     = 5
# }

#############################################
# DEV BACKEND VMSS (COMMENTED - Using AKS instead)
#############################################

# module "dev_backend_vmss" {
#   source                         = "../../modules/azurerm_linux_vmss"
#   virtual_machine_scale_set_name = "dev-backend-vmss"
#   resource_group_name            = module.dev_spoke_resource_group.name
#   location                       = var.location
#   subnet_id                      = module.dev_spoke_vnet.subnet_ids["backend"]
#   admin_username                 = "azureuser"
#   sku                            = "Standard_B2s"
#   instance_count                 = 2
#
#   secret_name   = "dev-vm-admin-password"
#   key_vault_id  = module.dev_key_vault.key_vault_id
#
#   tags                = var.tags
# }

#############################################
# DEV AKS CLUSTER
#############################################

module "dev_aks" {
  source              = "../../modules/aks"
  cluster_name        = "dev-aks-cluster"
  resource_group_name = module.dev_spoke_resource_group.name
  location            = var.location
  dns_prefix          = "dev-aks"
  kubernetes_version  = "1.27"
  node_pool_vm_size   = "Standard_B2s"
  node_pool_count     = 2
  vnet_subnet_id      = module.dev_spoke_vnet.subnet_ids["backend"]
  tags                = var.tags
}

#############################################
# DEV SQL DATABASE
#############################################

module "dev_sql" {
  source              = "../../modules/azurerm_mssql"
  sql_server_name     = "dev-spoke-sql-server"
  sql_database_name   = "dev-spoke-database"
  admin_login         = "sqladminuser"
  admin_password      = var.vm_admin_password
  resource_group_name = module.dev_spoke_resource_group.name
  location            = var.location
  tags                = var.tags
  
  # Allow backend subnet to access SQL
  private_endpoint_subnet_id = module.dev_spoke_vnet.subnet_ids["backend"]
}#############################################
