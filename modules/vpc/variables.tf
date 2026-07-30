variable "vpc_cidr" {
  description = "The vpc cidr of the project"
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "The two public subnet for the project"
  type = list(string)
  default = ["10.0.0.0/24", "10.0.1.0/24"]
}

variable "private_subnet_cidr" {
  description = "The two private subnet cidr for the project"
  type=list(string)
  default = ["10.0.2.0/24", "10.0.3.0/24"]
}

variable "project_name" {
  description = "The project name"
  type = string
  default = "shopNaija"
}


variable "azs" {
  description = "Availability zones for the subnets"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}