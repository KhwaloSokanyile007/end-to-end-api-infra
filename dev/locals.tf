locals {
  tags = {
    ConfigManagement = "terraform"
    Owner            = "KIA Retail"
    Environment      = local.environment
  }
  region      = "us-east-1"
  environment = "dev"
}
