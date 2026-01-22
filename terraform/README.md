# Descope App Infrastructure

Terraform configuration for deploying the Descope authentication React application to AWS.

## Architecture

This Terraform configuration creates the following AWS resources:

- **S3 Bucket**: Hosts the static website files with versioning and encryption enabled
- **CloudFront Distribution**: CDN for HTTPS content delivery with custom domain
- **ACM Certificate**: SSL/TLS certificate for the custom domain
- **Route 53 Records**: DNS A and AAAA records pointing to CloudFront
- **Security Headers**: CloudFront response headers policy for enhanced security

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform 1.0 or later installed
- Node.js and npm installed (for building the React app)
- Access to Route 53 hosted zone for `sb.fullbay.com`

## Configuration

1. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Review and adjust variables in `terraform.tfvars` if needed. Default values are:
   - `aws_region`: us-west-2
   - `environment`: production
   - `domain_name`: descope.sb.fullbay.com
   - `parent_zone_name`: sb.fullbay.com

## Deployment

### Initial Deployment

1. Initialize Terraform:
   ```bash
   cd terraform
   terraform init
   ```

2. Review the planned changes:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

   This will:
   - Create all AWS resources
   - Build the React application
   - Deploy the built files to S3
   - Invalidate the CloudFront cache

4. Wait for ACM certificate validation and CloudFront distribution deployment (can take 15-45 minutes)

### Subsequent Deployments

After making changes to the application code:

```bash
cd terraform
terraform apply
```

The deployment resource will automatically:
- Build the latest version of the app
- Sync files to S3
- Invalidate CloudFront cache

## Manual Deployment

If you need to deploy without running Terraform:

```bash
# Build the app
cd ..
npm run build

# Deploy to S3
aws s3 sync dist/ s3://YOUR_BUCKET_NAME/ \
  --delete \
  --cache-control "public, max-age=31536000, immutable" \
  --exclude "index.html"

aws s3 cp dist/index.html s3://YOUR_BUCKET_NAME/index.html \
  --cache-control "no-cache, no-store, must-revalidate" \
  --metadata-directive REPLACE

# Invalidate CloudFront cache
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"
```

## Outputs

After successful deployment, Terraform outputs the following information:

- `s3_bucket_name`: Name of the S3 bucket
- `cloudfront_distribution_id`: CloudFront distribution ID
- `cloudfront_domain_name`: CloudFront domain name
- `website_url`: Full HTTPS URL of the website
- `acm_certificate_arn`: ARN of the SSL certificate
- `route53_record_fqdn`: Fully qualified domain name

## Security Features

- S3 bucket has public access blocked
- CloudFront Origin Access Control for secure S3 access
- SSL/TLS certificate for HTTPS
- Security headers (HSTS, CSP, X-Frame-Options, etc.)
- Content Security Policy configured for Descope API
- TLS 1.2 minimum protocol version

## Resource Naming

Resources are named using the pattern: `descope-app-{environment}-{resource}`

Example: `descope-app-production-123456789012` (S3 bucket)

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

Warning: This will delete all resources including the S3 bucket and its contents.

## Troubleshooting

### ACM Certificate Validation Stuck

If certificate validation takes longer than expected:
1. Check Route 53 for the validation CNAME record
2. Verify DNS propagation using `dig` or `nslookup`
3. Wait up to 30 minutes for validation to complete

### CloudFront Deployment Slow

CloudFront distributions can take 15-45 minutes to deploy or update. This is normal AWS behavior.

### Build Failures

If the build fails during Terraform apply:
1. Ensure Node.js and npm are installed
2. Verify `.env` file exists with correct Descope project ID
3. Run `npm install` and `npm run build` manually to test

### S3 Sync Issues

If S3 sync fails:
1. Verify AWS credentials have S3 permissions
2. Check the bucket exists: `aws s3 ls`
3. Review IAM permissions for S3 and CloudFront

## Cost Estimation

Approximate monthly costs (us-west-2):
- S3 Storage: $0.023 per GB (~$0.50/month for typical app)
- CloudFront: First 1TB free, then $0.085/GB
- Route 53: $0.50 per hosted zone per month
- ACM Certificate: Free

Total estimated cost: $1-5/month for typical traffic levels
