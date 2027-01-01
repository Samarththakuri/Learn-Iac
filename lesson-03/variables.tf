variable "aws_region" {
  decription = "AWS region for the s3 bucket"
  type       = string
  default    = "ap-south-1"
}

variable "project_name" {
  description = "This is the projects name"
  type        = string
  default     = "static-site"
  validation {
    condition     = can(regex("[a-z0-9-]+$", var.project_name))
    error_message = "project may contain only lowercase character , digits and hyphens"
  }
}

variable "environment" {
  description = "Deployment env"
  type        = string
  default     = "dev"
  validation {
    //list and then the comparing variable
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev,staging or prod"
  }
}

