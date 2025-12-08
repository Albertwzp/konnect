
terraform {
  required_providers {
    konnect = {
      source  = "kong/konnect"
    }
  }
}

provider "konnect" {
  server_url            = "https://us.api.konghq.com"
}

