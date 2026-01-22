# AWS AppSync GraphQL API with Descope OIDC Authentication
# This file contains the AppSync API configuration for the descope-app-graphql API

# CloudWatch Logs role for AppSync
resource "aws_iam_role" "appsync_logs" {
  name = "${var.environment}-appsync-logs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "appsync.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "${var.environment}-appsync-logs-role"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Attach CloudWatch Logs policy to AppSync role
resource "aws_iam_role_policy_attachment" "appsync_logs" {
  role       = aws_iam_role.appsync_logs.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSAppSyncPushToCloudWatchLogs"
}

# CloudWatch Log Group for AppSync API
resource "aws_cloudwatch_log_group" "appsync" {
  name              = "/aws/appsync/${var.environment}-descope-app-graphql"
  retention_in_days = 7

  tags = {
    Name        = "${var.environment}-appsync-logs"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# AppSync GraphQL API
resource "aws_appsync_graphql_api" "main" {
  name                = "${var.environment}-descope-app-graphql"
  authentication_type = "OPENID_CONNECT"
  schema              = file("${path.module}/appsync_schema.graphql")

  openid_connect_config {
    issuer    = var.descope_issuer_url
    client_id = var.descope_project_id
  }

  log_config {
    cloudwatch_logs_role_arn = aws_iam_role.appsync_logs.arn
    field_log_level          = "ALL"
    exclude_verbose_content  = false
  }

  tags = {
    Name        = "${var.environment}-descope-app-graphql"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# NONE Data Source for simple resolvers
resource "aws_appsync_datasource" "none" {
  api_id = aws_appsync_graphql_api.main.id
  name   = "NoneDataSource"
  type   = "NONE"
}

# Resolver for hello query
resource "aws_appsync_resolver" "hello" {
  api_id      = aws_appsync_graphql_api.main.id
  type        = "Query"
  field       = "hello"
  data_source = aws_appsync_datasource.none.name

  request_template = <<EOF
{
  "version": "2018-05-29",
  "payload": {}
}
EOF

  response_template = <<EOF
"Hello from AppSync! You are authenticated."
EOF
}
