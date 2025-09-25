terraform {
  required_version = ">= 1.6.0"
  required_providers {
    okta = {
      source  = "okta/okta"
      version = ">= 4.0.0"
    }
  }
}

provider "okta" {
  org_name  = "example"   # or env vars
  base_url  = "okta.com"
  api_token = "env:OKTA_API_TOKEN"
}
