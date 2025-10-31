module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.0.0"

  name = var.vpc_name
  cidr = var.vpc_cidr
  azs  = ["${var.region}a", "${var.region}b", "${var.region}c"]

  # --- Public Subnets (for NAT Gateway only)
  public_subnets = [
    for k, v in local.azs : cidrsubnet(var.vpc_cidr, 8, k)
  ]

  # --- Private Subnets (for Lambda with Internet egress via NAT)
  private_subnets = [
    for k, v in local.azs : cidrsubnet(var.vpc_cidr, 8, k + 4)
  ]

  # --- Isolated Subnets (for secure, no-egress Lambda)
  intra_subnets = [
    for k, v in local.azs : cidrsubnet(var.vpc_cidr, 8, k + 8)
  ]

  # Networking and NAT configuration
  enable_nat_gateway       = true
  single_nat_gateway       = true
  enable_dns_hostnames     = true
  enable_dns_support       = true
  map_public_ip_on_launch  = false

  # Tagging
  public_subnet_tags = { Tier = "public" }
  private_subnet_tags = { Tier = "private" }
  intra_subnet_tags   = { Tier = "isolated" }
  vpc_tags            = { Name = "${var.vpc_name}" }

}
