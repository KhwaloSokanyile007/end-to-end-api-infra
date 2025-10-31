# --- Public API SG ---
resource "aws_security_group" "public_api_sg" {
  name        = var.public-api-sg-name
  description = "Allow inbound HTTPS from internet"
  vpc_id      = var.vpc-id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# --- Private Lambda SG ---
resource "aws_security_group" "private_lambda_sg" {
  name        = var.private-lambda-sg-name
  description = "Private Lambda"
  vpc_id      = var.vpc-id
}

# --- Private API SG ---
resource "aws_security_group" "private_api_sg" {
  name        = var.private-api-sg-name
  description = "Private API Gateway"
  vpc_id      = var.vpc-id
}

# --- Isolated Lambda SG ---
resource "aws_security_group" "intra_lambda_sg" {
  name        = var.intra-lambda-sg-name
  description = "Isolated Lambda"
  vpc_id      = var.vpc-id
}

# --- Endpoint SG ---
resource "aws_security_group" "vpc_endpoint_sg" {
  name        = var.s3-endpoint-sg-name
  description = "S3/Interface Endpoint SG"
  vpc_id      = var.vpc-id
}

# Private Lambda → Private API
resource "aws_security_group_rule" "private_api_ingress_from_private_lambda" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.private_lambda_sg.id
  security_group_id        = aws_security_group.private_api_sg.id
}

# Private API → Private Lambda
resource "aws_security_group_rule" "private_lambda_ingress_from_private_api" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.private_api_sg.id
  security_group_id        = aws_security_group.private_lambda_sg.id
}

# Intra Lambda → Private API
resource "aws_security_group_rule" "private_api_ingress_from_intra_lambda" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.intra_lambda_sg.id
  security_group_id        = aws_security_group.private_api_sg.id
}

# Private API → Intra Lambda (if required)
resource "aws_security_group_rule" "intra_lambda_ingress_from_private_api" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.private_api_sg.id
  security_group_id        = aws_security_group.intra_lambda_sg.id
}

# Intra Lambda → S3 Endpoint
resource "aws_security_group_rule" "endpoint_ingress_from_intra_lambda" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.intra_lambda_sg.id
  security_group_id        = aws_security_group.vpc_endpoint_sg.id
}

# Egress rules (default all open)
resource "aws_security_group_rule" "private_lambda_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.private_lambda_sg.id
}

resource "aws_security_group_rule" "private_api_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.private_api_sg.id
}

resource "aws_security_group_rule" "intra_lambda_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.intra_lambda_sg.id
}

resource "aws_security_group_rule" "vpc_endpoint_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.vpc_endpoint_sg.id
}
