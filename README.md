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

