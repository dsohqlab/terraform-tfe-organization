variable "name" {
  description = "The name of the organization"
  type        = string
}

variable "email" {
  description = "The admin email address of the organization"
  type        = string
}

variable "allow_force_delete_workspaces" {
  default     = false
  description = "(Optional) Whether to allow force delete workspaces"
  type        = bool
}

variable "assessments_enforced" {
  default     = false
  description = "(Optional) Whether to enforce policy checks for Terraform runs"
  type        = bool
}

variable "cost_estimation_enabled" {
  default     = false
  description = "(Optional) Whether to allow cost estimation"
  type        = bool
}

variable "send_passing_statuses_for_untriggered_speculative_plans" {
  default     = false
  description = "(Optional) Whether to send passing statuses for untriggered speculative plans"
  type        = bool
}

variable "session_remember_minutes" {
  default     = 20160
  description = "(Optional) Session expiration in minutes"
  type        = number
}

variable "session_timeout_minutes" {
  default     = 20160
  description = "(Optional) Session timeout after inactivity in minutes"
  type        = number
}

variable "collaborator_auth_policy" {
  default     = "password"
  description = "(Optional) Authentication policy (password or two_factor_mandatory)"
  type        = string

  validation {
    condition     = contains(["password", "two_factor_mandatory"], var.collaborator_auth_policy)
    error_message = "value must be either password or two_factor_mandatory"
  }
}

variable "owners_team_saml_role_id" {
  default     = null
  description = "(Optional) The name of the owners team"
  type        = string
}

variable "members" {
  default     = []
  description = "A list of email addresses of organization members"
  type        = list(string)
}

variable "rotation_days" {
  default     = 90
  description = "Number of days to rotate the token"
  type        = number
}

variable "force_regenerate" {
  default     = false
  description = "(Optional) If set to true, a new token will be generated even if a token already exists. This will invalidate the existing token!"
  type        = bool
}

variable "agent_pools" {
  default     = {}
  description = "Agent pools to create in the organization"
  type = map(object({
    agents                = optional(list(string), [])
    allowed_workspace_ids = optional(list(string), [])
    organization_scoped   = optional(bool, false)
  }))
}
