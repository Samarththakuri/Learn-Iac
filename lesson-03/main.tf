terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # These tags are added to every taggable resource automatically
  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"
  bucket_name = "${local.name_prefix}-${random_id.suffix.hex}"

  # Folder that holds the website, and every file inside it (recursive)
  site_dir   = "${path.module}/www"
  site_files = fileset(local.site_dir, "**")
  //this will make a set of all the files present in the folder
  //fileset() scans the specified directory and returns a set containing the relative paths of files it finds.

  # File extension -> Content-Type header that S3 will serve
  mime_types = {
    html = "text/html"
    css  = "text/css"
    js   = "text/javascript"
    json = "application/json"
    txt  = "text/plain"
    png  = "image/png"
    jpg  = "image/jpeg"
    jpeg = "image/jpeg"
    gif  = "image/gif"
    svg  = "image/svg+xml"
    ico  = "image/x-icon"
    webp = "image/webp"
  }
}

resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "site" {
  bucket = local.bucket_name

  # Demo setting: lets `terraform destroy` delete the bucket even if it
  # contains objects Terraform does not know about.
  force_destroy = true
}
//even though s3 are private in nature these access act as an hard gaurdrails for security

resource "aws_s3_bucket_public_access_block" "site" {
  bucket = aws_s3_bucket.site.id
  //the bucket names is what specifies but pura block chaihye isme karne ke liye 
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "site" {
  bucket = aws_s3_bucket.site.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_object" "site" {
  for_each = local.site_files
  //for each creates one aws_s3_object per file from the statefiles set(each file is an individual s3 object)

  bucket = aws_s3_bucket.site.id
  key    = each.value
  source = "${local.site_dir}/${each.value}"
  //ishi ke wajah se s3 maintains the same folder structure as the one locally
  # etag makes Terraform re-upload a file when its content changes
  etag = filemd5("${local.site_dir}/${each.value}")
  //checks the mime type so the client visiting knows the extensioon ---more about this in the copy
  content_type = lookup(
    local.mime_types,
    lower(regex("[^.]+$", each.value)),
    "application/octet-stream"
  )
}

