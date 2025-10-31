# IAM Role outputs
output "lambda_role_arn" {
  description = "ARN of the IAM role for Lambda"
  value       = aws_iam_role.lambda_role.arn
}

output "lambda_role_name" {
  description = "Name of the IAM role for Lambda"
  value       = aws_iam_role.lambda_role.name
}

# IAM Policy outputs
output "lambda_policy_arn" {
  description = "ARN of the IAM policy attached to Lambda"
  value       = aws_iam_policy.lambda_policy.arn
}

output "lambda_policy_name" {
  description = "Name of the IAM policy attached to Lambda"
  value       = aws_iam_policy.lambda_policy.name
}

# Lambda Function outputs
output "intra_lambda_function_name" {
  description = "Name of the intra Lambda function"
  value       = aws_lambda_function.intra_lambda.function_name
}

output "intra_lambda_function_arn" {
  description = "ARN of the intra Lambda function"
  value       = aws_lambda_function.intra_lambda.arn
}

output "intra-lambda-role" {
  description = "ARN of the role for lambda"
  value = aws_iam_role.lambda_role.arn
}