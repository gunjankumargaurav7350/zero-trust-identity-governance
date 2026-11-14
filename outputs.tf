output "policy_set_definition_id" {
  description = "ID of the Zero Trust Policy Set Definition"
  value       = module.policy_initiatives.policy_set_definition_id
}

output "policy_assignments" {
  description = "Map of applied Zero Trust subscription policy assignments"
  value       = module.policy_initiatives.policy_assignments
}

output "pim_eligible_role_assignments" {
  description = "Map of Entra ID PIM eligible role assignments managed via for_each"
  value       = module.entra_pim.pim_eligible_role_assignments
}
