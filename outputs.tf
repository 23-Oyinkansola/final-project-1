output "alb_dns_name" {
  value = module.ec2.alb_dns_name
}

output "api_endpoint" {
  value = module.api_gateway.api_endpoint
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket for uploads"
  value       = module.s3.bucket_name
}