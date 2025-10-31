# WAFv2 Web ACL ARN
output "public_api_waf_arn" {
  description = "ARN of the WAFv2 Web ACL attached to the Public API Gateway"
  value       = aws_wafv2_web_acl.public_api_waf.arn
}

# WAFv2 Web ACL ID
output "public_api_waf_id" {
  description = "ID of the WAFv2 Web ACL"
  value       = aws_wafv2_web_acl.public_api_waf.id
}

# WAFv2 Web ACL name
output "public_api_waf_name" {
  description = "Name of the WAFv2 Web ACL"
  value       = aws_wafv2_web_acl.public_api_waf.name
}

# Associated API Gateway ARN
output "public_api_waf_associated_api" {
  description = "The API Gateway ARN associated with this WAF"
  value       = aws_wafv2_web_acl_association.attach_public_api.resource_arn
}
