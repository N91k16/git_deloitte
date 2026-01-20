# output "azurerm_resource_group_id" {
#   description = "The IDs of the created Resource Groups"
#   value = { for k, rg in azurerm_resource_group.rgblock : k => rg.id }
# }


output "resource_group_id" {
  value = {
    for k, rg in azurerm_resource_group.rgblock : k => {
      id       = rg.id
      name     = rg.name
      location = rg.location
    }
  }
}