# Lambda Permission outputs
output "lambda_permission_id" {
  description = "ID of the Lambda permission allowing API Gateway to invoke"
  value       = aws_lambda_permission.api_gateway_invoke.id
}

output "lambda_permission_statement_id" {
  description = "Statement ID of the Lambda permission"
  value       = aws_lambda_permission.api_gateway_invoke.statement_id
}

output "public_api_arn" {
  description = "ARN of the public API Gateway"
  value = aws_api_gateway_rest_api.public_api.arn
}

# API Gateway outputs
output "public_api_id" {
  description = "ID of the public API Gateway"
  value       = aws_api_gateway_rest_api.public_api.id
}

output "public_api_name" {
  description = "Name of the public API Gateway"
  value       = aws_api_gateway_rest_api.public_api.name
}

output "public_api_execution_arn" {
  description = "Execution ARN of the public API Gateway (useful for WAF or permissions)"
  value       = aws_api_gateway_rest_api.public_api.execution_arn
}


# API Resource outputs
output "api_resource_id" {
  description = "ID of the resource in API Gateway"
  value       = aws_api_gateway_resource.api_resource.id
}

# API Method outputs
output "api_method_http_method" {
  description = "HTTP method of the API Gateway method"
  value       = aws_api_gateway_method.get_method.http_method
}

# API Integration outputs
output "api_integration_uri" {
  description = "Integration URI (Lambda ARN) for the API method"
  value       = aws_api_gateway_integration.lambda_integration.uri
}

# API Deployment outputs
output "api_deployment_id" {
  description = "ID of the API Gateway deployment"
  value       = aws_api_gateway_deployment.api_deployment.id
}

output "public_api_gateway_execution_arn" {
  description = "Execution ARN of the private API Gateway"
  value       = aws_api_gateway_rest_api.public_api.execution_arn
}

output "public_api_stage_arn" {
  description = "Stage ARN of the public API Gateway"
  value       = aws_api_gateway_stage.public_api_stage.arn
}