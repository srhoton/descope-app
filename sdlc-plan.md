# SDLC Plan: Descope Authentication React App with AWS Infrastructure

## Status: In Progress
## Created: 2026-01-22
## Last Updated: 2026-01-22

## Original Request
> In this directory we are going to build out a react application that will utilize AWS. To be clear, we will not be using AWS Amplify, but rather the AWS SDK directly. The functionality should be fairly simple initially. What we want to do is:
> 1. Have the react application be resolvable under the descope.sb.fullbay.com domain. The sb.fullbay.com domain is already hosted in AWS Route 53, and you have aws credentials with permissions to manage Route 53 records for that domain (and use the cli).
> 2. The application should use descope for user authentication. The descope project is already created with id P38a668rJn8AUs65nESCiJqendj6. Let me know if you need any other details about the descope project to make it work with https://github.com/descope/descope-js.
> 3. The app itself should simply log someone into descope, and if they are logged in they should see a welcome message with their email address and other information in their JWT. If they are not logged in, they should see a login form.
> 4. In a directory called "terraform" we want to have terraform code that will create any necessary AWS resources to host the react application. This should include an S3 bucket for static website hosting, a CloudFront distribution to serve the content over HTTPS, and any necessary Route 53 records to point descope.sb.fullbay.com to the CloudFront distribution. The terraform code should be modular and follow best practices. The terraform should fully deploy the react application as part of its process.

## Clarifications
- **Authentication flow**: Magic Link initially
- **Flow IDs**: Using default flows (no custom flow IDs created)
- **Descope base URL**: https://api.descope.com
- **JWT claims**: Email and standard claims are fine
- **Token refresh**: Yes, implement token refresh
- **AWS region**: us-west-2
- **AWS profile**: Use default credentials in shell
- **ACM certificate**: Create a new certificate for descope.sb.fullbay.com
- **Terraform state**: Local storage is fine
- **Backend config**: None - this is all new
- **Build approach**: Use null_resource with local-exec
- **Build artifacts**: Gitignore dist folder
- **Config storage**: Environment variables for project ID
- **Logout button**: Yes, include logout button
- **Styling**: Tailwind with minimal design
- **Environments**: Just one for now

## Architecture Overview

This project consists of two main components working together:

1. **React Application**: A single-page application using Vite, React 18, TypeScript, and Tailwind CSS. The app integrates with Descope for authentication using Magic Link flow, displaying user information from JWT claims when authenticated.

2. **AWS Infrastructure**: Terraform-managed infrastructure including:
   - S3 bucket for static website hosting
   - CloudFront distribution for HTTPS content delivery
   - ACM certificate for SSL/TLS
   - Route 53 DNS records pointing descope.sb.fullbay.com to CloudFront
   - Automated build and deployment of React app to S3

## Components

### Component: React Application
- **Type**: frontend
- **Technology**: React 18 + TypeScript + Vite + Tailwind CSS
- **Subagent**: react-agent
- **Status**: Approved
- **Dependencies**: None
- **Description**: Single-page React application with Descope authentication (Magic Link), JWT token management with refresh, and user profile display
- **Files**:
  - package.json
  - tsconfig.json
  - vite.config.ts
  - tailwind.config.js
  - postcss.config.js
  - index.html
  - src/main.tsx
  - src/App.tsx
  - src/components/LoginForm.tsx
  - src/components/UserProfile.tsx
  - src/hooks/useDescope.ts
  - src/contexts/AuthContext.tsx
  - src/types/auth.ts
  - src/utils/jwt.ts
  - src/styles/index.css
  - .env.example
  - .env
  - .gitignore
  - README.md
  - src/__tests__/setup.ts
  - .eslintrc.cjs
  - tsconfig.node.json
- **Review History**:
  - 2026-01-22 Functional Review: Pass - Fixed circular dependency in useDescope hook
  - All requirements met: Magic Link auth, JWT refresh, user display, logout, environment config
  - 2026-01-22 Quality Review: Pass - Excellent code quality, proper TypeScript, security, accessibility

### Component: Terraform Infrastructure
- **Type**: infrastructure
- **Technology**: Terraform + AWS (S3, CloudFront, Route53, ACM)
- **Subagent**: terraform-agent
- **Status**: Approved
- **Dependencies**: React Application (needs build artifacts)
- **Description**: Complete AWS infrastructure for hosting static React app with HTTPS and custom domain, including automated deployment
- **Files**:
  - terraform/main.tf
  - terraform/variables.tf
  - terraform/outputs.tf
  - terraform/versions.tf
  - terraform/s3.tf
  - terraform/cloudfront.tf
  - terraform/acm.tf
  - terraform/route53.tf
  - terraform/deployment.tf
  - terraform/terraform.tfvars.example
  - terraform/.gitignore
  - terraform/README.md
- **Review History**:
  - 2026-01-22 Functional Review: Pass - All infrastructure components properly configured
  - S3 hosting, CloudFront CDN, ACM cert, Route53 records, automated deployment all implemented
  - 2026-01-22 Quality Review: Pass - Modular structure, proper security, comprehensive documentation

## Implementation Order
1. React Application - Must be implemented first so build artifacts exist for Terraform deployment
2. Terraform Infrastructure - Depends on React app being buildable

## Commits
- [ ] React Application: Add Descope authentication React app with Magic Link flow
- [ ] Terraform Infrastructure: Add AWS infrastructure for static site hosting with CloudFront and Route53

## Current Phase
**Phase**: 4-Commit
**Current Component**: React Application
**Current Action**: Committing approved code

## Error Log
None yet
