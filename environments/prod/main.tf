#############################################
# PROD RESOURCE GROUPS
#############################################

module "prod_hub_resource_group" {
  source              = "../../modules/azurerm_resource_group"
  resource_group_name = "prod-hub-rg"
  location            = var.location
  tags                = var.tags
}

module "prod_spoke_resource_group" {
  source              = "../../modules/azurerm_resource_group"
  resource_group_name = "prod-spoke-rg"
  location            = var.location
  tags                = var.tags
}

#############################################
# PROD HUB VNET
#############################################

module "prod_hub_vnet" {
  source              = "../../modules/azurerm_vnet"
  vnets               = var.hub_vnet
  resource_group_name = module.prod_hub_resource_group.name
  location            = var.location
  tags                = var.tags
}

#############################################
# PROD SPOKE VNET
#############################################

module "prod_spoke_vnet" {
  source              = "../../modules/azurerm_vnet"
  vnets               = var.spoke_vnet
  resource_group_name = module.prod_spoke_resource_group.name
  location            = var.location
  tags                = var.tags
}

#############################################
# PROD VNET PEERING
#############################################

module "prod_vnet_peering" {
  source                         = "../../modules/azurerm_vnet_peering"
  hub_vnet_id                    = module.prod_hub_vnet.vnet_ids["prod-hub-vnet"]
  spoke_vnet_id                  = module.prod_spoke_vnet.vnet_ids["prod-spoke-vnet"]
  hub_vnet_name                  = "prod-hub-vnet"
  spoke_vnet_name                = "prod-spoke-vnet"
  hub_resource_group_name        = module.prod_hub_resource_group.name
  spoke_resource_group_name      = module.prod_spoke_resource_group.name
  hub_to_spoke_peering_name      = "prod-hub-to-spoke-peer"
  spoke_to_hub_peering_name      = "prod-spoke-to-hub-peer"
}

#############################################
# PROD BASTION (Hub)
#############################################

module "prod_bastion" {
  source                  = "../../modules/azurerm_bastion"
  bastion_host_name       = "prod-hub-bastion"
  bastion_public_ip_name  = "prod-hub-bastion-pip"
  subnet_id               = module.prod_hub_vnet.subnet_ids["AzureBastionSubnet"]
  resource_group_name     = module.prod_hub_resource_group.name
  location                = var.location
  tags                    = var.tags
}

#############################################
# PROD KEY VAULT (COMMENTED - Not needed with AKS)
#############################################

# module "prod_key_vault" {
#   source              = "../../modules/azurerm_keyvault"
#   key_vault_name      = "prod-hub-kv"
#   secret_name         = "prod-vm-admin-password"
#   secret_value        = var.vm_admin_password
#   resource_group_name = module.prod_hub_resource_group.name
#   location            = var.location
#   tags                = var.tags
# }

#############################################
# PROD NSG (Dynamic Rules)
#############################################

module "prod_spoke_nsg" {
  source                      = "../../modules/azurerm_nsg"
  network_security_group_name = "prod-spoke-nsg"
  security_rules              = var.nsg_rules
  resource_group_name         = module.prod_spoke_resource_group.name
  location                    = var.location
  tags                        = var.tags
  
  # Associate NSG with subnets
  subnet_ids_for_association = {
    "frontend" = module.prod_spoke_vnet.subnet_ids["frontend"]
    "backend"  = module.prod_spoke_vnet.subnet_ids["backend"]
    "database" = module.prod_spoke_vnet.subnet_ids["database"]
  }
}

#############################################
# PROD LOAD BALANCER (COMMENTED - Using AKS instead)
#############################################

# module "prod_frontend_load_balancer" {
#   source              = "../../modules/azurerm_loadbalancer"
#   public_ip_name      = "prod-frontend-lb-pip"
#   load_balancer_name  = "prod-frontend-lb"
#   resource_group_name = module.prod_spoke_resource_group.name
#   location            = var.location
#   tags                = var.tags
# }

#############################################
# PROD FRONTEND VMSS (COMMENTED - Using AKS instead)
#############################################

# module "prod_frontend_vmss" {
#   source                         = "../../modules/azurerm_linux_vmss"
#   virtual_machine_scale_set_name = "prod-frontend-vmss"
#   resource_group_name            = module.prod_spoke_resource_group.name
#   location                       = var.location
#   subnet_id                      = module.prod_spoke_vnet.subnet_ids["frontend"]
#   admin_username                 = "azureuser"
#   sku                            = "Standard_D2s_v3"
#   instance_count                 = 3
#
#   secret_name  = "prod-vm-admin-password"
#   key_vault_id = module.prod_key_vault.key_vault_id
#   backend_pool_ids = [module.prod_frontend_load_balancer.backend_pool_id]
#   tags                = var.tags
# }

#############################################
# PROD FRONTEND VMSS AUTOSCALE (COMMENTED - Using AKS instead)
#############################################

# module "prod_frontend_vmss_autoscale" {
#   source              = "../../modules/azurerm_monitor_autoscale_setting"
#   autoscale_name      = "prod-frontend-vmss-autoscale"
#   resource_group_name = module.prod_spoke_resource_group.name
#   location            = var.location
#   target_resource_id  = module.prod_frontend_vmss.vmss_id
#
#   default_capacity = 3
#   min_capacity     = 3
#   max_capacity     = 10
# }

#############################################
# PROD BACKEND VMSS (COMMENTED - Using AKS instead)
#############################################

# module "prod_backend_vmss" {
#   source                         = "../../modules/azurerm_linux_vmss"
#   virtual_machine_scale_set_name = "prod-backend-vmss"
#   resource_group_name            = module.prod_spoke_resource_group.name
#   location                       = var.location
#   subnet_id                      = module.prod_spoke_vnet.subnet_ids["backend"]
#   admin_username                 = "azureuser"
#   sku                            = "Standard_D2s_v3"
#   instance_count                 = 3
#
#   secret_name  = "prod-vm-admin-password"
#   key_vault_id = module.prod_key_vault.key_vault_id
#   tags                = var.tags
# }

#############################################
# PROD BACKEND VMSS AUTOSCALE (COMMENTED - Using AKS instead)
#############################################

# module "prod_backend_vmss_autoscale" {
#   source              = "../../modules/azurerm_monitor_autoscale_setting"
#   autoscale_name      = "prod-backend-vmss-autoscale"
#   resource_group_name = module.prod_spoke_resource_group.name
#   location            = var.location
#   target_resource_id  = module.prod_backend_vmss.vmss_id
#
#   default_capacity = 3
#   min_capacity     = 2
#   max_capacity     = 8
# }

#############################################
# PROD AKS CLUSTER
#############################################

module "prod_aks" {
  source              = "../../modules/aks"
  cluster_name        = "prod-aks-cluster"
  resource_group_name = module.prod_spoke_resource_group.name
  location            = var.location
  dns_prefix          = "prod-aks"
  kubernetes_version  = "1.27"
  node_pool_vm_size   = "Standard_D2s_v3"
  node_pool_count     = 3
  vnet_subnet_id      = module.prod_spoke_vnet.subnet_ids["backend"]
  tags                = var.tags
}

#############################################
# PROD SQL DATABASE
#############################################

module "prod_sql" {
  source              = "../../modules/azurerm_mssql"
  sql_server_name     = "prod-spoke-sql-server"
  sql_database_name   = "prod-spoke-database"
  admin_login         = "sqladminuser"
  admin_password      = var.vm_admin_password
  resource_group_name = module.prod_spoke_resource_group.name
  location            = var.location
  tags                = var.tags
  
  private_endpoint_subnet_id = module.prod_spoke_vnet.subnet_ids["database"]

}