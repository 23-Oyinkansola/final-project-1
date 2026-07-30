resource "aws_lambda_function" "upload_handler" {
  filename      = "${path.module}/function/index.py.zip"
  function_name = "${var.project_name}-upload-handler"
  role          = var.lambda_role_arn
  handler       = "index.handler"
  runtime       = "python3.12"
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowExecutionFromS3"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.upload_handler.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = var.bucket_arn
}

resource "aws_s3_bucket_notification" "upload_trigger" {
  bucket = var.bucket_name

  lambda_function {
    lambda_function_arn = aws_lambda_function.upload_handler.arn
    events               = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.allow_s3]
}