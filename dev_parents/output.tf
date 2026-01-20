output "merarg" {
  # module.<MODULE_NAME>.<OUTPUT_NAME_INSIDE_CHILD>
  value = module.rgmodule.resource_group_id
}


# Output for Storage Account module
output "merastg" {
  # module.<MODULE_NAME>.<OUTPUT_NAME_INSIDE_CHILD>
  value = module.stgmodule.storage_account_ids
}