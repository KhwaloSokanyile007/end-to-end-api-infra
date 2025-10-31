# S3 Bucket outputs
output "private_bucket_name" {
  description = "Name of the private S3 bucket"
  value       = aws_s3_bucket.private_bucket.bucket
}

output "private_bucket_arn" {
  description = "ARN of the private S3 bucket"
  value       = aws_s3_bucket.private_bucket.arn
}

# Public access block outputs
output "public_access_block_id" {
  description = "ID of the S3 account public access block"
  value       = aws_s3_account_public_access_block.block_public_access.id
}

# Server-side encryption configuration outputs
output "sse_configuration_id" {
  description = "ID of the server-side encryption configuration"
  value       = aws_s3_bucket_server_side_encryption_configuration.sse_configuration.id
}

# S3 Bucket Policy outputs
output "private_bucket_policy_id" {
  description = "ID of the S3 bucket policy enforcing secure transport"
  value       = aws_s3_bucket_policy.private_bucket_policy.id
}
