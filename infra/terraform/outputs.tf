output "acr_name" {
  value = azurerm_container_registry.acr.name
}

output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "aml_workspace_name" {
  description = "Name of the Azure Machine Learning Workspace"
  value       = azurerm_machine_learning_workspace.aml.name
}

output "resource_group_name" {
  description = "Name of the Resource Group"
  value       = azurerm_resource_group.rg.name
}
