variable "rgp" {
  type        = map(object({
    name     = string
    location = string
  }))
  description = "The Resource Groups to be created"
}


variable "stgp" {
  type        = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
  }))
  description = "The Storage Accounts to be created"
}


variable "containerp" {
  description = "A map of storage container configurations"
  type = map(object({
    name               = string
    container_access_type = string
    stg1               = string 
    #  passed_stg_ids = { for k, v in module.stgmodule.stg_output : k => v.id }
  }))
}


variable "vnetp" {
  description = "A map of virtual network configurations"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
  }))
}


variable "subnetp" {
  description = "A map of subnet configurations"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}









variable "environment" {
  default = "dev"
  
}