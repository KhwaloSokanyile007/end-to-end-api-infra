# WAFv2 Web ACL with Managed Rules for SQLi and XSS
resource "aws_wafv2_web_acl" "public_api_waf" {
  name  = var.waf-name
  scope = "REGIONAL"

  default_action {
    allow {}
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    sampled_requests_enabled   = true
    metric_name                = var.api-waf-name
  }

  # AWS managed common rules (recommended baseline)
  rule {
    name     = "AWS-AWSManagedCommonRuleSet"
    priority = 1

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    override_action {
      none {}
    }

    visibility_config {
      sampled_requests_enabled   = true
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedCommon"
    }
  }

}

# Associate the WAF to API Gateway
resource "aws_wafv2_web_acl_association" "attach_public_api" {
  resource_arn = var.api-gateway-arn
  web_acl_arn  = aws_wafv2_web_acl.public_api_waf.arn
}
