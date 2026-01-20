module "rgmodule" {
    source = "../dev_modules/Azurerm_resource_group"
    rgc    = var.rgp
}

module "stgmodule" {
    depends_on = [ module.rgmodule ]
    source = "../dev_modules/azurerm_storage_account"
    stgc   = var.stgp
    
    
}

module "stgcontainermodule" {
    depends_on = [ module.rgmodule, module.stgmodule ]
    source         = "../dev_modules/Azurerm_storage_container"
    containerc     = var.containerp
    # CORRECTED: Loop yahan module calling ke waqt lagega
    passed_stg_ids = { for k, v in module.stgmodule.storage_account_ids : k => v.id }
}


# module "vnetmodule" {
#     depends_on = [ module.rgmodule ]
#     source = "../dev_modules/Azurerm_virtual_network"
#     vnetc  = var.vnetp
# }


# module "subnetmodule" {
#     depends_on = [ module.rgmodule,module.vnetmodule ]
#     source          = "../dev_modules/azurerm_subnets"
#     subnetc         = var.subnetp
# }