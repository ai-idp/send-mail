output "lambda_function_name" {
  description = "Lambda function name"
  value       = module.lambda.function_name
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = module.lambda.function_arn
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = module.lambda.alb_dns_name
}
