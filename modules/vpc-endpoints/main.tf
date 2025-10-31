# S3 Gateway Endpoint
resource "aws_vpc_endpoint" "s3" {
  vpc_id       = var.vpc-id
  service_name = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids = var.route-table-ids
}

# API Gateway Interface Endpoint (for Private APIs)
resource "aws_vpc_endpoint" "api_gateway" {
  vpc_id            = var.vpc-id
  service_name      = "com.amazonaws.${var.region}.execute-api"
  vpc_endpoint_type = "Interface"
  subnet_ids        = var.subnet-ids
  security_group_ids = var.security-group-ids
  private_dns_enabled = true
}
