
resource "azurerm_storage_container" "storagecontainer" {
  for_each              = var.containerc
  name                  = each.value.name
  container_access_type = each.value.container_access_type

  storage_account_id    = var.passed_stg_ids[each.value.stg1]
}