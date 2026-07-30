

output "api_endpoint" {
  description = "The invoke URL for the API"
  value       = aws_apigatewayv2_stage.default.invoke_url
}