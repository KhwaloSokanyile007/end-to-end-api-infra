# IAM Role outputs
output "lambda_role_id" {
  description = "ID of the Lambda IAM Role"
  value       = aws_iam_role.lambda_role.id
}

output "lambda_role_arn" {
  description = "ARN of the Lambda IAM Role"
  value       = aws_iam_role.lambda_role.arn
}

# IAM Policy outputs
output "lambda_policy_id" {
  description = "ID of the IAM policy attached to the Lambda"
  value       = aws_iam_policy.lambda_policy.id
}

output "lambda_policy_arn" {
  description = "ARN of the IAM policy attached to the Lambda"
  value       = aws_iam_policy.lambda_policy.arn
}

# IAM Role-Policy Attachment outputs
output "lambda_policy_attachment_id" {
  description = "ID of the Lambda policy attachment"
  value       = aws_iam_role_policy_attachment.lambda_policy_attachment.id
}

# Lambda Function outputs
output "private_lambda_function_name" {
  description = "Name of the private Lambda function"
  value       = aws_lambda_function.private_lambda.function_name
}

output "private_lambda_function_arn" {
  description = "ARN of the private Lambda function"
  value       = aws_lambda_function.private_lambda.arn
}

output "private_lambda_function_id" {
  description = "ID of the private Lambda function"
  value       = aws_lambda_function.private_lambda.id
}


output "intra-lambda-role" {
  description = "ARN of the role for lambda"
  value = aws_iam_role.lambda_role.arn
}