variable "role_name" {}
variable "policy-name" {}
variable "private-lambda-name" {}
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