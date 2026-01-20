# resource "azurerm_resource_group" "rgblock" {
#     for_each = var.rgc
#   name     = each.value.name
#   location = each.value
# }


resource "azurerm_resource_group" "rgblock" {
    for_each = var.rgc
  name     = each.value.name
  location = each.value.location
}

