output "bucket_arn" {
  description = "The bucket arn"
  value = aws_s3_bucket.project_s3_bucket.arn
}

output "bucket_name" {
  description = "The name of the bucket"
  value = aws_s3_bucket.project_s3_bucket.id
}