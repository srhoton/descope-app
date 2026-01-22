# Main Terraform configuration file
# This file serves as the entry point for the infrastructure

# All resources are defined in separate files:
# - versions.tf: Terraform and provider versions
# - variables.tf: Input variables
# - outputs.tf: Output values
# - s3.tf: S3 bucket for website hosting
# - cloudfront.tf: CloudFront distribution
# - acm.tf: ACM certificate for SSL/TLS
# - route53.tf: Route 53 DNS records
# - deployment.tf: Application build and deployment automation
