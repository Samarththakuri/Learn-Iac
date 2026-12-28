terraform {
  required_version = ">=1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

//this block configures the aws plugin.
provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "sams-bucket" //this has to be globally unique
  tags = {
    Enviroment = "testing"
    Managed-By = "terraform"
  }
}