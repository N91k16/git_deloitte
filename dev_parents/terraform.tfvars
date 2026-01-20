

rgp = {
  "rg1" = {
    name     = "DevResourceGroup-${var.environment}"
    location = "West Europe"
  }
}

stgp = {
  "stg1" = {
    name                     = "kumarambeyaptt"
    resource_group_name      = "DevResourceGroup"
    location                 = "West Europe"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}


containerp = {
  "container1" = {
    name                  = "containerone"
    container_access_type = "private"
    stg1                  = "stg1" # CORRECTED: Sirf key ka naam likhein
  }
}

# 1 Hub and 2 Spoke Vnets***************Network coniguration *****************************************
vnetp = {
  "HubVnet" = {
    name                = "HubVNet1"
    address_space       = ["15.0.0.0/16"]
    location            = "West Europe"
    resource_group_name = "DevResourceGroup"
  }
  "Spoke1Vnet" = {
    name                = "SpokeVNet1"
    address_space       = ["16.0.0.0/16"]
    location            = "West Europe"
    resource_group_name = "DevResourceGroup"
  }
  "Spoke2Vnet" = {
    name                = "SpokeVNet2"
    address_space       = ["17.0.0.0/16"]
    location            = "West Europe"
    resource_group_name = "DevResourceGroup"
  }
}

# Subnets: Hub ke liye Firewall subnets aur Spokes ke liye Front/Back subnets
subnetp = {
  # --- HUB SUBNETS ---
  "hub_fw" = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "HubVNet1"
    address_prefixes     = ["15.0.1.0/24"]
  }
    "appgateway" = {
    name                 = "appgw-subnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "HubVNet1"
    address_prefixes     = ["15.0.2.0/24"]
  }
  
  # --- SPOKE 1 SUBNETS ---
  "spoke1_front" = {
    name                 = "s1-frontend-subnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "SpokeVNet1"
    address_prefixes     = ["16.0.1.0/24"]
  }
  "spoke1_back" = {
    name                 = "s1-backend-subnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "SpokeVNet1"
    address_prefixes     = ["16.0.2.0/24"]
  }

  # --- SPOKE 2 SUBNETS ---
  "spoke2_front" = {
    name                 = "s2-frontend-subnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "SpokeVNet2"
    address_prefixes     = ["17.0.1.0/24"]
  }
  "spoke2_back" = {
    name                 = "s2-backend-subnet"
    resource_group_name  = "DevResourceGroup"
    virtual_network_name = "SpokeVNet2"
    address_prefixes     = ["17.0.2.0/24"]
  }
}