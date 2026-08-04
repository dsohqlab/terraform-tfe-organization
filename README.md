# terraform-tfe-organization

Terraform module to manage Terraform Cloud/Enterprise organization.

## Usage

[Generat user token](https://app.terraform.io/app/settings/tokens)

### Minimal

```hcl
module "tfc_org" {
  source  = "dsohqlab/organization/tfe"
  version = "~> 1.0.0"

  name          = "dsohqlab"
  email         = "info@dsohqlab.com"
  rotation_days = 180
}
```

## Examples

- [Complete](https://github.com/dsohqlab/terraform-tfe-organization/tree/main/examples/complete)

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11.1 |
| <a name="requirement_tfe"></a> [tfe](#requirement\_tfe) | >= 0.68 |
| <a name="requirement_time"></a> [time](#requirement\_time) | >= 0.13 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_tfe"></a> [tfe](#provider\_tfe) | >= 0.68 |
| <a name="provider_time"></a> [time](#provider\_time) | >= 0.13 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [tfe_agent_pool.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/agent_pool) | resource |
| [tfe_agent_pool_allowed_workspaces.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/agent_pool_allowed_workspaces) | resource |
| [tfe_agent_token.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/agent_token) | resource |
| [tfe_organization.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/organization) | resource |
| [tfe_organization_membership.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/organization_membership) | resource |
| [tfe_organization_token.this](https://registry.terraform.io/providers/hashicorp/tfe/latest/docs/resources/organization_token) | resource |
| [time_rotating.this](https://registry.terraform.io/providers/hashicorp/time/latest/docs/resources/rotating) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_agent_pools"></a> [agent\_pools](#input\_agent\_pools) | Agent pools to create in the organization | <pre>map(object({<br/>    agents                = optional(list(string), [])<br/>    allowed_workspace_ids = optional(list(string), [])<br/>    organization_scoped   = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_allow_force_delete_workspaces"></a> [allow\_force\_delete\_workspaces](#input\_allow\_force\_delete\_workspaces) | (Optional) Whether to allow force delete workspaces | `bool` | `false` | no |
| <a name="input_assessments_enforced"></a> [assessments\_enforced](#input\_assessments\_enforced) | (Optional) Whether to enforce policy checks for Terraform runs | `bool` | `false` | no |
| <a name="input_collaborator_auth_policy"></a> [collaborator\_auth\_policy](#input\_collaborator\_auth\_policy) | (Optional) Authentication policy (password or two\_factor\_mandatory) | `string` | `"password"` | no |
| <a name="input_cost_estimation_enabled"></a> [cost\_estimation\_enabled](#input\_cost\_estimation\_enabled) | (Optional) Whether to allow cost estimation | `bool` | `false` | no |
| <a name="input_email"></a> [email](#input\_email) | The admin email address of the organization | `string` | n/a | yes |
| <a name="input_force_regenerate"></a> [force\_regenerate](#input\_force\_regenerate) | (Optional) If set to true, a new token will be generated even if a token already exists. This will invalidate the existing token! | `bool` | `false` | no |
| <a name="input_members"></a> [members](#input\_members) | A list of email addresses of organization members | `list(string)` | `[]` | no |
| <a name="input_name"></a> [name](#input\_name) | The name of the organization | `string` | n/a | yes |
| <a name="input_owners_team_saml_role_id"></a> [owners\_team\_saml\_role\_id](#input\_owners\_team\_saml\_role\_id) | (Optional) The name of the owners team | `string` | `null` | no |
| <a name="input_rotation_days"></a> [rotation\_days](#input\_rotation\_days) | Number of days to rotate the token | `number` | `90` | no |
| <a name="input_send_passing_statuses_for_untriggered_speculative_plans"></a> [send\_passing\_statuses\_for\_untriggered\_speculative\_plans](#input\_send\_passing\_statuses\_for\_untriggered\_speculative\_plans) | (Optional) Whether to send passing statuses for untriggered speculative plans | `bool` | `false` | no |
| <a name="input_session_remember_minutes"></a> [session\_remember\_minutes](#input\_session\_remember\_minutes) | (Optional) Session expiration in minutes | `number` | `20160` | no |
| <a name="input_session_timeout_minutes"></a> [session\_timeout\_minutes](#input\_session\_timeout\_minutes) | (Optional) Session timeout after inactivity in minutes | `number` | `20160` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_agent_pool_ids"></a> [agent\_pool\_ids](#output\_agent\_pool\_ids) | Map of agent pool IDs. |
| <a name="output_agent_pools"></a> [agent\_pools](#output\_agent\_pools) | Agent pools. |
| <a name="output_agent_tokens"></a> [agent\_tokens](#output\_agent\_tokens) | Agent tokens. |
| <a name="output_id"></a> [id](#output\_id) | Organization ID. |
| <a name="output_members"></a> [members](#output\_members) | Organization members. |
| <a name="output_name"></a> [name](#output\_name) | Organization name. |
| <a name="output_next_token_rotation"></a> [next\_token\_rotation](#output\_next\_token\_rotation) | Next organization token rotation timestamp. |
| <a name="output_organization"></a> [organization](#output\_organization) | Terraform Cloud/Enterprise organization. |
| <a name="output_organization_token"></a> [organization\_token](#output\_organization\_token) | Organization API token. |
| <a name="output_organization_token_expiration"></a> [organization\_token\_expiration](#output\_organization\_token\_expiration) | Organization token expiration timestamp. |
| <a name="output_organization_token_id"></a> [organization\_token\_id](#output\_organization\_token\_id) | Organization token ID. |
