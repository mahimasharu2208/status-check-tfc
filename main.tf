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
  bucket = "tfc-github-test-bucket-unique-17341" # MUST be globally unique
  
  tags = {
    Name        = "Managed by TFC via GitHub Actions"
    Environment = "Test"
  }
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
