variable "vpc-id" {}

variable "region" {}

variable "subnet-ids" {
    type = list(string)
}

variable "route-table-ids" {}

variable "security-group-ids" {
    type = list(string)
}  

variable "tags" {}