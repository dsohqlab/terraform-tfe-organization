resource "tfe_organization" "this" {
  name  = var.name
  email = var.email

  allow_force_delete_workspaces                           = var.allow_force_delete_workspaces
  assessments_enforced                                    = var.assessments_enforced
  cost_estimation_enabled                                 = var.cost_estimation_enabled
  send_passing_statuses_for_untriggered_speculative_plans = var.send_passing_statuses_for_untriggered_speculative_plans

  collaborator_auth_policy = var.collaborator_auth_policy
  owners_team_saml_role_id = var.owners_team_saml_role_id
  session_remember_minutes = var.session_remember_minutes
  session_timeout_minutes  = var.session_timeout_minutes
}

resource "tfe_organization_membership" "this" {
  for_each = toset(var.members)

  organization = tfe_organization.this.name
  email        = each.key
}

resource "time_rotating" "this" {
  rotation_days = var.rotation_days
}

resource "tfe_organization_token" "this" {
  organization     = tfe_organization.this.name
  force_regenerate = var.force_regenerate
  expired_at       = time_rotating.this.rotation_rfc3339
}

resource "tfe_agent_pool" "this" {
  for_each = var.agent_pools

  name                = each.key
  organization        = tfe_organization.this.name
  organization_scoped = each.value.organization_scoped
}

resource "tfe_agent_pool_allowed_workspaces" "this" {
  for_each = { for k, v in var.agent_pools : k => v if v.organization_scoped == false }

  agent_pool_id         = tfe_agent_pool.this[each.key].id
  allowed_workspace_ids = each.value.allowed_workspace_ids
}

resource "tfe_agent_token" "this" {
  for_each = merge(flatten([for k, v in var.agent_pools : { for agent in v.agents : "${k}_${agent}" => {
    agent_name    = agent
    agent_pool_id = tfe_agent_pool.this[k].id
  } }])...)

  agent_pool_id = each.value.agent_pool_id
  description   = each.value.agent_name
}
