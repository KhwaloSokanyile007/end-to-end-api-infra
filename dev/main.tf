data "aws_region" "current" {}
module "vpc" {
  source   = "../modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "main-vpc"
  region   = "us-east-1"
  tags     = local.tags
}

module "security-groups" {
  source                 = "../modules/security-groups"
  vpc-id                 = module.vpc.vpc_id
  public-api-sg-name     = "public-api-sg"
  private-api-sg-name    = "private-api-sg"
  private-lambda-sg-name = "private-lambda-sg"
  intra-lambda-sg-name   = "intra-lambda-sg"
  s3-endpoint-sg-name    = "vpc-endpoint-sg"
}

module "vpc-endpoints" {
  source             = "../modules/vpc-endpoints"
  vpc-id             = module.vpc.vpc_id
  region             = "us-east-1"
  subnet-ids         = module.vpc.private_subnet_ids
  route-table-ids    = module.vpc.private_route_table_ids
  security-group-ids = [module.security-groups.s3_endpoint_sg_id]
  tags               = local.tags
}


module "public-api-gateway" {
  source               = "../modules/public-api-gateway"
  api-name             = "public-api"
  lambda-function-name = module.private-lambda.private_lambda_function_name
  lambda-arn           = "arn:aws:apigateway:${data.aws_region.current.name}:lambda:path/2015-03-31/functions/${module.private-lambda.private_lambda_function_arn}/invocations"
  api-domain-name      = "api.example.com"
  stage-name           = "dev"
  tags                 = local.tags
}

module "private-api-gateway" {
  source               = "../modules/private-api-gateway"
  api-name             = "private-api"
  stage-name           = "dev"
  lambda-function-name = module.intra-lambda.intra_lambda_function_name
  lambda-arn           = "arn:aws:apigateway:${data.aws_region.current.name}:lambda:path/2015-03-31/functions/${module.intra-lambda.intra_lambda_function_arn}/invocations"
  vpc-id               = module.vpc.vpc_id
  region               = "us-east-1"
  api-domain-name      = "private-api.example.com"
  vpc-endpoint-ids     = [module.vpc-endpoints.api_gateway_vpc_endpoint_id]
  subnet-ids           = module.vpc.private_subnet_ids
  security-group-ids   = [module.security-groups.private_api_sg_id]
  tags                 = local.tags
}

module "private-lambda" {
  source              = "../modules/private-lambda"
  role_name           = "private-lambda-role"
  policy-name         = "private-lambda-policy"
  private-lambda-name = "private-lambda-function"
  timeout             = 15
  subnet-ids          = module.vpc.private_subnet_ids
  security-group-ids  = [module.security-groups.private_lambda_sg_id, module.security-groups.intra_lambda_sg_id]
  tags                = local.tags
}

module "intra-lambda" {
  source             = "../modules/intra-lambda"
  role-name          = "intra-lambda-role"
  policy-name        = "intra-lambda-policy"
  intra-lambda-name  = "intra-lambda-function"
  s3-bucket-arn      = module.s3.private_bucket_arn
  timeout            = 15
  subnet-ids         = module.vpc.intra_subnet_ids
  security-group-ids = [module.security-groups.intra_lambda_sg_id]
  tags               = local.tags
}

module "s3" {
  source      = "../modules/s3"
  bucket-name = "khwalos-bucket-123456"
  tags        = local.tags
}

module "waf" {
  source          = "../modules/waf"
  waf-name        = "main-waf"
  api-gateway-arn = module.public-api-gateway.public_api_stage_arn
  api-waf-name    = "public-api-waf"
  tags            = local.tags
}
