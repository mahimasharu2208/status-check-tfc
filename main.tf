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

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "tfc-demo-bucket-12345"
}

resource "aws_dynamodb_table" "demo_table" {
  name         = "tfc-demo-table-no"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

