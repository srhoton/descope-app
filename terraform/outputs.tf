output "s3_bucket_name" {
  description = "Name of the S3 bucket hosting the website"
  value       = aws_s3_bucket.website.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.website.arn
}

output "cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_domain_name" {
  description = "Domain name of the CloudFront distribution"
  value       = aws_cloudfront_distribution.website.domain_name
}

output "website_url" {
  description = "URL of the website"
  value       = "https://${var.domain_name}"
}

output "acm_certificate_arn" {
  description = "ARN of the ACM certificate"
  value       = aws_acm_certificate.website.arn
}

output "route53_record_name" {
  description = "Name of the Route 53 A record"
  value       = aws_route53_record.website.name
}

output "route53_record_fqdn" {
  description = "Fully qualified domain name of the Route 53 record"
  value       = aws_route53_record.website.fqdn
}

output "appsync_api_id" {
  description = "ID of the AppSync GraphQL API"
  value       = aws_appsync_graphql_api.main.id
}

output "appsync_api_url" {
  description = "URL of the AppSync GraphQL API"
  value       = aws_appsync_graphql_api.main.uris["GRAPHQL"]
}

output "appsync_api_arn" {
  description = "ARN of the AppSync GraphQL API"
  value       = aws_appsync_graphql_api.main.arn
}

output "appsync_authentication_type" {
  description = "Authentication type configured for AppSync API"
  value       = aws_appsync_graphql_api.main.authentication_type
}
