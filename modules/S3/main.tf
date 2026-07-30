resource "aws_s3_bucket" "project_s3_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "${var.project_name}-uploads"
  }
}

resource "aws_s3_bucket_versioning" "versioning_s3" {
  bucket = aws_s3_bucket.project_s3_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "example" {
  bucket = aws_s3_bucket.project_s3_bucket.bucket

  rule {
    id = "Move old uploads to cheaper storage"

    filter {
      object_size_greater_than = 1
    }

    status = "Enabled"

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
  }
}