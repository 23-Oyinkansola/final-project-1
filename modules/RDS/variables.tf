variable "project_name" {
  description = "The name of the project"
  type = string
  default = "shopnaija"
}

variable "private_subnet_ids" {
  description = "The private subnet id"
  type = list(string)
}

variable "rds_sg_id" {
  description = "The rds security group the project"
  type = string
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
