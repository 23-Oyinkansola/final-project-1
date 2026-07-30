variable "project_name" {
  description = "The name of the project"
  type = string
  default = "shopNaija"
}

variable "lambda_role_arn" {
  description = "The ARN of the lambda IAM role"
  type = string
}

variable "bucket_name" {
  description = "The S3 bucket that would triggers the lambda"
  type = string
}

variable "bucket_arn" {
  description = "The S3 bucket ARN,needed for the trigger permission"
  type = string
}