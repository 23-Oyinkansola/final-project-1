variable "project_name" {
  description = "The name of the project"
  type = string
  default = "shopNaija"
}

variable "lambda_function_name" {
  description = "The lambda function name,needed for the permission"
  type        = string
}

variable "lambda_invoke_arn" {
  description = "Invoke ARN of the Lambda function"
  type        = string
}