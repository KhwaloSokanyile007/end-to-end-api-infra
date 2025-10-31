# S3 Gateway Endpoint ID
output "s3_vpc_endpoint_id" {
  description = "ID of the S3 Gateway VPC Endpoint"
  value       = aws_vpc_endpoint.s3.id
}

# API Gateway Interface Endpoint ID
output "api_gateway_vpc_endpoint_id" {
  description = "ID of the API Gateway Interface VPC Endpoint"
  value       = aws_vpc_endpoint.api_gateway.id
}

