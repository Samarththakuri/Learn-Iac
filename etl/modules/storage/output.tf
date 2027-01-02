output "raw_bucket_id" {
  description = "Name (id) of the raw bucket."
  value       = aws_s3_bucket.raw.id
}

output "raw_bucket_name" {
  description = "Name of the raw bucket (alias of raw_bucket_id, for readability)."
  value       = aws_s3_bucket.raw.bucket
}

output "raw_bucket_arn" {
  description = "ARN of the raw bucket. Append /* for object-level IAM permissions."
  value       = aws_s3_bucket.raw.arn
}

output "processed_bucket_id" {
  description = "Name (id) of the processed bucket."
  value       = aws_s3_bucket.processed.id
}

output "processed_bucket_name" {
  description = "Name of the processed bucket."
  value       = aws_s3_bucket.processed.bucket
}

output "processed_bucket_arn" {
  description = "ARN of the processed bucket."
  value       = aws_s3_bucket.processed.arn
}

output "results_bucket_id" {
  description = "Name (id) of the Athena results bucket."
  value       = aws_s3_bucket.results.id
}

output "results_bucket_name" {
  description = "Name of the Athena results bucket."
  value       = aws_s3_bucket.results.bucket
}

output "results_bucket_arn" {
  description = "ARN of the Athena results bucket."
  value       = aws_s3_bucket.results.arn
}
