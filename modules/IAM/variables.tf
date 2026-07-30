variable "project_name" {
  description = "The project name, used for naming IAM resources"
  type        = string
  default     = "shopnaija"
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket that EC2 and Lambda roles need access to"
  type        = string
}