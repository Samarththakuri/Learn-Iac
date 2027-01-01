//this modules is responsible for defining the configuration requirements of the storage of this pipeline
//we know child modules need to have definations that are there within the root modules

variable "raw_bucket_name" {
  description = "Name of the raw (CSV landing) bucket. Must be globally unique across all AWS accounts."
  type        = string
}

variable "processed_bucket_name" {
  description = "Name of the processed (Parquet) bucket."
  type        = string
}

variable "results_bucket_name" {
  description = "Name of the Athena query results bucket."
  type        = string
}
//Means that an object becomes eligible for transition to STANDARD_IA after 90 days
variable "processed_ia_transition_days" {
  description = "Days before processed objects move to STANDARD_IA."
  type        = number
  default     = 90
}
//same here too , after 365 move it to glacier but instand retrievals one is to be considered
variable "processed_glacier_transition_days" {
  description = "Days before processed objects move to GLACIER. Note: Athena cannot read GLACIER objects."
  type        = number
  default     = 365
}
//tells which athena query result objects are to be deleted ->30days
variable "results_expiration_days" {
  description = "Days before Athena query results are deleted."
  type        = number
  default     = 30
}
//this one is for versioning purpose 
variable "raw_noncurrent_version_days" {
  description = "Days to keep non-current (overwritten) versions of raw CSVs."
  type        = number
  default     = 90
}

variable "force_destroy" {
  description = <<-EOT
    true  = `terraform destroy` empties the buckets first. Required for the
            teardown instructions in this project to work in one command.
    false = destroy fails on a non-empty bucket. Use this for production, where
            an accidental destroy must not silently delete data.
  EOT

  type    = bool
  default = true
}