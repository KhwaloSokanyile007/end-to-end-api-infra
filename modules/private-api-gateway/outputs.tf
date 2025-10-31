# Lambda Permission outputs
output "private_lambda_permission_id" {
  description = "ID of the Lambda permission allowing private API Gateway to invoke"
  value       = aws_lambda_permission.private_api_gateway_invoke.id
}

output "private_api_arn" {
  description = "ARN of the private API Gateway"
  value = aws_api_gateway_rest_api.private_api.arn
}

# Private API Gateway outputs
output "private_api_gateway_id" {
  description = "ID of the private API Gateway"
  value       = aws_api_gateway_rest_api.private_api.id
}

output "private_api_gateway_name" {
  description = "Name of the private API Gateway"
  value       = aws_api_gateway_rest_api.private_api.name
}

output "private_api_gateway_execution_arn" {
  description = "Execution ARN of the private API Gateway"
  value       = aws_api_gateway_rest_api.private_api.execution_arn
}

# API Resource outputs
output "private_api_resource_id" {
  description = "Resource ID of the private API path"
  value       = aws_api_gateway_resource.private_api_resource.id
}

output "private_api_resource_path" {
  description = "Path part of the private API resource"
  value       = aws_api_gateway_resource.private_api_resource.path_part
}

# API Method outputs
output "private_api_method_http" {
  description = "HTTP method for the private API resource"
  value       = aws_api_gateway_method.get_method.http_method
}

# API Integration outputs
output "private_api_integration_uri" {
  description = "URI of Lambda integration for the private API"
  value       = aws_api_gateway_integration.lambda_integration.uri
}

# API Deployment outputs
output "private_api_deployment_id" {
  description = "Deployment ID of the private API"
  value       = aws_api_gateway_deployment.api_deployment.id
}
