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
  length    = 2
  separator = "-"
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "example" {
  bucket = "my-unique-demo-bucket-12345"

  tags = {
    Name        = "example-bucket"
    Environment = "dev"
  }
}
