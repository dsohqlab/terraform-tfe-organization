# Example module usage
module "organization" {
  source  = "../.."

  name  = "example-platform"
  email = "terraform-admin@example.com"

  collaborator_auth_policy = "two_factor_mandatory"

  allow_force_delete_workspaces   = false
  assessments_enforced            = true
  cost_estimation_enabled         = true
  force_regenerate                = false
  rotation_days                   = 90
  session_remember_minutes        = 10080
  session_timeout_minutes         = 1440

  members = [
    "alice@example.com",
    "bob@example.com",
    "charlie@example.com"
  ]

  agent_pools = {
    production = {
      organization_scoped = true
      agents = [
        "prod-agent-01",
        "prod-agent-02"
      ]
    }
    shared = {
      organization_scoped = false
      allowed_workspace_ids = [
        "ws-xxxxxxxxxxxxxxxx",
        "ws-yyyyyyyyyyyyyyyy"
      ]
      agents = [
        "shared-agent-01",
        "shared-agent-02",
        "shared-agent-03"
      ]
    }
  }
}
