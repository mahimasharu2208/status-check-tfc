terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # Change to your desired region
}

# A simple resource: AWS S3 Bucket
resource "aws_s3_bucket" "example" {
  bucket = "tfc-github-test-bucket-unique-1745341" # MUST be globally unique
  
  tags = {
    Name        = "Managed by TFC via GitHub Actions"
    Environment = "Test"
  }
}
