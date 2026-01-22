# AppSync API Testing Guide

This guide provides instructions for testing the AWS AppSync GraphQL API protected by Descope authentication.

## Prerequisites

- Access to the Descope console (https://app.descope.com)
- Descope Project ID: `P38a668rJn8AUs65nESCiJqendj6`
- AppSync API URL (obtained from Terraform outputs)
- A tool to make HTTP requests (curl, Postman, or GraphQL client)

## Step 1: Obtain a Descope JWT Token

### Option A: Using the React Application

1. Navigate to https://descope.sb.fullbay.com
2. Sign in using Magic Link authentication
3. Open browser Developer Tools (F12)
4. Go to Application/Storage -> Local Storage
5. Find the Descope session token (key: `DS` or `DSR`)
6. Copy the JWT token value

### Option B: Using Descope Console

1. Log in to Descope Console: https://app.descope.com
2. Navigate to your project: P38a668rJn8AUs65nESCiJqendj6
3. Go to "Testing" or "Users" section
4. Generate a test token for a user
5. Copy the JWT token

### Option C: Using Descope Authentication Flow Directly

```bash
# This is an example - actual implementation depends on your Descope flow configuration
curl -X POST 'https://api.descope.com/v1/auth/magiclink/signin/email' \
  -H 'Content-Type: application/json' \
  -H 'Authorization: Bearer <Descope-Project-ID>' \
  -d '{
    "loginId": "user@example.com"
  }'

# Follow the magic link in your email
# The response will contain a sessionJwt field
```

## Step 2: Get Your AppSync API URL

After deploying the Terraform configuration, get your AppSync API URL:

```bash
cd terraform
terraform output appsync_api_url
```

The output will look like:
```
https://abcdefghijklmnopqrstuvwxyz.appsync-api.us-west-2.amazonaws.com/graphql
```

## Step 3: Test the API

### Using curl

Replace `<YOUR_APPSYNC_URL>` with your actual AppSync API URL and `<YOUR_JWT_TOKEN>` with your Descope JWT token:

```bash
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: <YOUR_JWT_TOKEN>" \
  -d '{"query":"query { hello }"}' \
  <YOUR_APPSYNC_URL>
```

### Expected Response

```json
{
  "data": {
    "hello": "Hello from AppSync! You are authenticated."
  }
}
```

### Using Postman

1. Create a new POST request
2. Set URL to your AppSync API endpoint
3. Set Headers:
   - `Content-Type`: `application/json`
   - `Authorization`: `<YOUR_JWT_TOKEN>`
4. Set Body (raw JSON):
   ```json
   {
     "query": "query { hello }"
   }
   ```
5. Click Send

### Using GraphQL Playground or Apollo Studio

1. Open your GraphQL client
2. Set endpoint to your AppSync API URL
3. Add HTTP Header:
   - Key: `Authorization`
   - Value: `<YOUR_JWT_TOKEN>`
4. Run this query:
   ```graphql
   query {
     hello
   }
   ```

## Step 4: Test Authentication Failures

### Test without JWT token

```bash
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{"query":"query { hello }"}' \
  <YOUR_APPSYNC_URL>
```

Expected response:
```json
{
  "errors": [
    {
      "errorType": "UnauthorizedException",
      "message": "You are not authorized to make this call."
    }
  ]
}
```

### Test with invalid JWT token

```bash
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: invalid.jwt.token" \
  -d '{"query":"query { hello }"}' \
  <YOUR_APPSYNC_URL>
```

Expected response:
```json
{
  "errors": [
    {
      "errorType": "UnauthorizedException",
      "message": "You are not authorized to make this call."
    }
  ]
}
```

## GraphQL Schema

The API currently supports the following schema:

```graphql
type Query {
  hello: String!
}

schema {
  query: Query
}
```

## Sample Queries

### Hello Query

```graphql
query {
  hello
}
```

Response:
```json
{
  "data": {
    "hello": "Hello from AppSync! You are authenticated."
  }
}
```

## Troubleshooting

### Error: "You are not authorized to make this call"

This error occurs when:
- No JWT token is provided in the Authorization header
- The JWT token is invalid or expired
- The JWT token is not from the correct Descope project
- The JWT token format is incorrect

**Solution**: Ensure you're using a valid, non-expired JWT token from Descope project P38a668rJn8AUs65nESCiJqendj6

### Error: "Network Error" or "Failed to fetch"

This error occurs when:
- The AppSync API URL is incorrect
- There are network connectivity issues
- CORS configuration is not set up properly (for browser-based clients)

**Solution**: Verify the API URL from Terraform outputs and check network connectivity

### JWT Token Expiration

Descope JWT tokens typically expire after a certain period. If you receive authentication errors:
1. Check token expiration time (decode the JWT at https://jwt.io)
2. Obtain a new token by signing in again
3. Use the fresh token for API calls

## CloudWatch Logs

To view API logs and debug issues:

1. Go to AWS CloudWatch Console
2. Navigate to Log Groups
3. Find log group: `/aws/appsync/production-descope-app-graphql`
4. View recent log streams for request/response details

## Next Steps

Once you've verified the API is working correctly:
1. Integrate the AppSync API with your React application
2. Add more queries and mutations to the GraphQL schema
3. Implement data sources (DynamoDB, Lambda, etc.) for real application logic
4. Add authorization rules for different user roles
5. Implement error handling and logging in your client application

## Additional Resources

- [Descope Documentation](https://docs.descope.com)
- [AWS AppSync Documentation](https://docs.aws.amazon.com/appsync/)
- [GraphQL Documentation](https://graphql.org/learn/)
- [JWT.io - JWT Decoder](https://jwt.io)
