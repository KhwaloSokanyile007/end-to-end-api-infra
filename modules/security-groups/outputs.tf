# Public API Gateway SG
output "public_api_sg_id" {
  description = "ID of the public API Gateway security group"
  value       = aws_security_group.public_api_sg.id
}

# Private Lambda SG
output "private_lambda_sg_id" {
  description = "ID of the private Lambda security group"
  value       = aws_security_group.private_lambda_sg.id
}

# Private API Gateway SG
output "private_api_sg_id" {
  description = "ID of the private API Gateway security group"
  value       = aws_security_group.private_api_sg.id
}

# Isolated Lambda SG
output "intra_lambda_sg_id" {
  description = "ID of the isolated Lambda security group"
  value       = aws_security_group.intra_lambda_sg.id
}

# S3 / VPC Endpoint SG
output "s3_endpoint_sg_id" {
  description = "ID of the security group used for VPC endpoints (e.g., S3 access)"
  value       = aws_security_group.vpc_endpoint_sg.id
}
