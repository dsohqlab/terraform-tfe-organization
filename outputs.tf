# Organization
output "organization" {
  description = "Terraform Cloud/Enterprise organization."
  value = {
    id    = tfe_organization.this.id
    name  = tfe_organization.this.name
    email = tfe_organization.this.email
  }
}

output "id" {
  description = "Organization ID."
  value       = tfe_organization.this.id
}

output "name" {
  description = "Organization name."
  value       = tfe_organization.this.name
}

# Members
output "members" {
  description = "Organization members."
  value = { for email, member in tfe_organization_membership.this : email => {
    id = member.id
    email = member.email }
  }
}

# Organization Token
output "organization_token" {
  description = "Organization API token."
  value       = tfe_organization_token.this.token
  sensitive   = true
}

output "organization_token_id" {
  description = "Organization token ID."
  value       = tfe_organization_token.this.id
}

output "organization_token_expiration" {
  description = "Organization token expiration timestamp."
  value       = tfe_organization_token.this.expired_at
}

# Agent Pools
output "agent_pools" {
  description = "Agent pools."
  value = { for name, pool in tfe_agent_pool.this : name => {
    id   = pool.id
    name = pool.name
    organization_scoped = pool.organization_scoped }
  }
}

output "agent_pool_ids" {
  description = "Map of agent pool IDs."
  value       = { for name, pool in tfe_agent_pool.this : name => pool.id }
}

# Agent Tokens
output "agent_tokens" {
  description = "Agent tokens."
  sensitive   = true

  value = { for name, token in tfe_agent_token.this : name => {
    id          = token.id
    description = token.description
    token = token.token }
  }
}

# Token Rotation
output "next_token_rotation" {
  description = "Next organization token rotation timestamp."
  value       = time_rotating.this.rotation_rfc3339
}
