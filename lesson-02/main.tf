terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = "api-south-1"
}

terraform {
  backend "s3" {
    bucket       = "sams-2377347hdhs"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    use_lockflie = "true"
    encrypt      = true
  }
}

resource "aws_s3_bucket" "test_backend" {
  bucket = "test-remote-backend-${random_string.bucket_suffix.result}"

  tags = {
    Name        = "Test Backend Bucket"
    Environment = "dev"
  }
}

resource "random_string" "bucket_suffix" {
  length  = 8
  special = false
  upper   = false
}