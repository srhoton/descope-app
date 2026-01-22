# SDLC Plan: AWS AppSync API with Descope Authentication

## Status: Complete
## Created: 2026-01-22 12:16:00
## Last Updated: 2026-01-22 12:20:00

## Original Request
> Build an AWS AppSync API that is protected by Descope authentication.
>
> ## Context
> We have an existing React application with Descope Magic Link authentication deployed at descope.sb.fullbay.com. The Descope project ID is P38a668rJn8AUs65nESCiJqendj6. Now we need to add an AppSync API protected by Descope.
>
> ## Requirements (User Confirmed)
> 1. **GraphQL Schema**: A simple "hello" query that returns a string when authenticated
> 2. **API Name**: `descope-app-graphql`
> 3. **Logging**: Include CloudWatch logging, but NO X-Ray tracing
> 4. **Testing Docs**: Include documentation on how to test the API with a Descope JWT token and sample queries
> 5. **API URL**: Use the default AppSync URL (no custom domain)
> 6. **OIDC Audience**: Use the Descope Project ID (P38a668rJn8AUs65nESCiJqendj6)
>
> ## Descope OIDC Configuration
> - Descope Project ID: P38a668rJn8AUs65nESCiJqendj6
> - OIDC Issuer URL: https://api.descope.com/P38a668rJn8AUs65nESCiJqendj6
>
> ## Technical Requirements
> - Follow the Descope documentation for AWS AppSync JWT authorizers: https://docs.descope.com/authorization/session-management/session-validation/oidc-jwt-authorizers/aws-app-sync
> - Use Terraform to provision the AppSync infrastructure
> - Add to the existing Terraform configuration in the terraform/ directory
> - Use existing AWS region (us-west-2) and credentials from shell
> - The AppSync API does NOT need to be connected to the React app yet
>
> ## Expected Deliverables
> - Terraform configuration for AppSync API with OIDC authorization
> - Simple GraphQL schema with a hello query
> - A resolver that returns success text when authenticated
> - Output the AppSync API URL and other relevant information
> - Testing documentation with sample queries

## Clarifications
All requirements were confirmed in the original request. No additional clarifications needed.

## Architecture Overview
The system will add an AWS AppSync GraphQL API to the existing infrastructure. The API will be protected using Descope OIDC authentication via JWT tokens. The AppSync API will use OIDC as the authorization type, configured to validate JWT tokens issued by Descope. A simple GraphQL schema will expose a "hello" query that returns a greeting message when the user is authenticated.

### Components:
1. AppSync GraphQL API with OIDC authorization
2. GraphQL schema defining the hello query
3. Lambda resolver (or NONE data source) for the hello query
4. CloudWatch logging for API monitoring
5. IAM roles and policies for AppSync service
6. Testing documentation with sample queries and JWT token usage

## Components

### Component: AppSync Infrastructure
- **Type**: infrastructure
- **Technology**: Terraform/AWS
- **Subagent**: terraform-agent
- **Status**: Approved
- **Dependencies**: None (adds to existing infrastructure)
- **Description**: Terraform configuration for AWS AppSync API with Descope OIDC authentication, GraphQL schema, resolvers, and CloudWatch logging
- **Files**:
  - `/Users/steverhoton/git/descope-app/terraform/appsync.tf` - Main AppSync resource configuration
  - `/Users/steverhoton/git/descope-app/terraform/appsync_schema.graphql` - GraphQL schema file
  - `/Users/steverhoton/git/descope-app/terraform/outputs.tf` - Add AppSync outputs (API URL, ID, etc.)
  - `/Users/steverhoton/git/descope-app/terraform/variables.tf` - Add Descope-related variables
  - `/Users/steverhoton/git/descope-app/terraform/APPSYNC_TESTING.md` - Testing documentation
- **Review History**:
  - 2026-01-22 12:18:00 Functional Review: Pass - All requirements met, proper OIDC configuration
  - 2026-01-22 12:19:00 Quality Review: Pass - Follows Terraform best practices, proper security and tagging

## Implementation Order
1. AppSync Infrastructure - Only component, no dependencies

## Commits
- [ ] AppSync Infrastructure: Add AWS AppSync API with Descope OIDC authentication

## Current Phase
**Phase**: 4-Commit
**Current Component**: AppSync Infrastructure
**Current Action**: Creating commit for AppSync infrastructure

## Error Log
None yet.
