variable "region" {
  description = "The aws region"
  type = string
  default = "us-east-1"
}

variable "project_name" {
  description = "The project name"
  type = string
  default = "shopnaija"
}

variable "vpc_cidr" {
  description = "The vpc cidr of the project"
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "The two public subnet for the project"
  type=list(string)
  default = ["10.0.0.0/24", "10.0.1.0/24"]
}

variable "private_subnet_cidr" {
  description = "The two private subnet cidr for the project"
  type=list(string)
  default = ["10.0.2.0/24", "10.0.3.0/24"]
}

variable "azs" {
  description = "Availability zones for the subnets"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "db_username" {
  description = "The username of the database"
  type = string
  default = "shopNaija_admin"
}

variable "db_password" {
  description = "The password of the database"
  type = string
  sensitive = true
}

variable "alert_email" {
  description = "Email address to receive alarm notifications"
  type        = string
}

variable "bucket_name" {
  description = "The  bucket name of the project"
  type = string
  default = "shopnaija-bucket-2026"
}

variable "ami_id" {
  description = "The ami for the bucket"
  type = string
  default = "value"
}