terraform {
  required_version = ">= 1.11.1"

  required_providers {
    tfe = {
      source  = "hashicorp/tfe"
      version = ">= 0.68"
    }
    time = {
      source  = "hashicorp/time"
      version = ">= 0.13"
    }
  }

  provider_meta "tfe" {
    user_agent = [
      "github.com/dsohqlab/terraform-tfe-organization"
    ]
  }
}
