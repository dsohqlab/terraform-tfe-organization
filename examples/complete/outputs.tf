output "organization_name" {
  value = module.organization.name
}

output "organization_id" {
  value = module.organization.id
}

output "agent_pool_ids" {
  value = module.organization.agent_pool_ids
}

output "members" {
  value = module.organization.members
}

output "next_rotation" {
  value = module.organization.next_token_rotation
}

output "organization_token" {
  value     = module.organization.organization_token
  sensitive = true
}

output "agent_tokens" {
  value     = module.organization.agent_tokens
  sensitive = true
}
