variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-west-2"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "Must be a valid AWS region format."
  }
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "Environment must be development, staging, or production."
  }
}

variable "domain_name" {
  description = "Full domain name for the application"
  type        = string
  default     = "descope.sb.fullbay.com"

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)*$", var.domain_name))
    error_message = "Must be a valid domain name."
  }
}

variable "parent_zone_name" {
  description = "Parent hosted zone name in Route 53"
  type        = string
  default     = "sb.fullbay.com"

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)*$", var.parent_zone_name))
    error_message = "Must be a valid domain name."
  }
}

variable "app_directory" {
  description = "Path to the application directory relative to terraform directory"
  type        = string
  default     = ".."
}

variable "cloudfront_price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_100"

  validation {
    condition     = contains(["PriceClass_100", "PriceClass_200", "PriceClass_All"], var.cloudfront_price_class)
    error_message = "Must be a valid CloudFront price class."
  }
}

variable "descope_project_id" {
  description = "Descope Project ID for OIDC authentication"
  type        = string
  default     = "P38a668rJn8AUs65nESCiJqendj6"

  validation {
    condition     = length(var.descope_project_id) > 0
    error_message = "Descope Project ID cannot be empty."
  }
}

variable "descope_issuer_url" {
  description = "Descope OIDC issuer URL"
  type        = string
  default     = "https://api.descope.com/v1/apps/P38a668rJn8AUs65nESCiJqendj6"

  validation {
    condition     = can(regex("^https://", var.descope_issuer_url))
    error_message = "Descope issuer URL must start with https://."
  }
}
