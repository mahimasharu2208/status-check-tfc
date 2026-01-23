terraform {
  cloud {
    organization = "auth-learning"

    workspaces {
      name = "status-check-tfc"
    }
  }

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "random" {}

resource "random_pet" "example" {
  length    = 4
  separator = "-"
}
