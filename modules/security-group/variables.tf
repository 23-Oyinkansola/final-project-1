variable "project_name" {
  description = "The project name"
  type = string
  default = "shopNaija"
}

variable "vpc_id" {
  description = "The VPC ID these security groups belong to"
  type        = string
}