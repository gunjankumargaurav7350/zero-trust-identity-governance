variable "target_subscription_ids" {
  type        = list(string)
  description = "Target subscription IDs to apply Zero Trust security governance baseline"
  default     = ["00000000-0000-0000-0000-000000000000"]
}

variable "pim_eligible_roles" {
  type = map(object({
    scope              = string
    role_definition_id = string
    principal_id       = string
    duration_hours     = optional(number, 8)
    start_date_time    = optional(string)
  }))
  description = "Map of Privileged Identity Management eligible roles evaluated with for_each"
  default = {
    "secops-contributor" = {
      scope              = "/subscriptions/00000000-0000-0000-0000-000000000000"
      role_definition_id = "/subscriptions/00000000-0000-0000-0000-000000000000/providers/Microsoft.Authorization/roleDefinitions/b24988ac-6180-42a0-ab82-48a7797a66f5"
      principal_id       = "00000000-0000-0000-0000-000000000000"
      duration_hours     = 8
    }
  }
}
