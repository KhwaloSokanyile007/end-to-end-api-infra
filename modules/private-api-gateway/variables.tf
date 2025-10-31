variable "api-name" {}

variable "stage-name" {}

variable "lambda-function-name" {}

variable "lambda-arn" {}

variable "vpc-id" {}

variable "region" {}

variable "api-domain-name" {}

variable "vpc-endpoint-ids" {
    type = list(string)
}

variable "subnet-ids" {
    type = list(string)
}

variable "security-group-ids" {
    type = list(string)
}   

variable "tags" {}