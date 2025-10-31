variable "role-name" {}
variable "policy-name" {}
variable "intra-lambda-name" {}
variable "s3-bucket-arn" {}
variable "timeout" {
  default = 30
}
variable "subnet-ids" {
    type = list(string)
}
variable "security-group-ids" {
    type = list(string)
}

variable "tags" {}