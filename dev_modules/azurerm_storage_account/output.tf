output "storage_account_ids" {
  description = "The IDs of the created Storage Accounts"
  value       = { for k, stg in azurerm_storage_account.stgblock : k => {
    id = stg.id
    name = stg.name
    account_tier = stg.account_tier
    account_replication_type = stg.account_replication_type
    resource_group_name       = stg.resource_group_name      # <- added
      location                  = stg.location                 # <- added
      # account_kind              = stg.kind                     # <- added (optional)
      primary_blob_endpoint     = stg.primary_blob_endpoint    # <- added (optional)

}
  }
}