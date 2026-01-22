resource "null_resource" "build_and_deploy" {
  triggers = {
    always_run = timestamp()
  }

  provisioner "local-exec" {
    command     = <<-EOT
      set -e

      # Navigate to app directory
      cd ${var.app_directory}

      # Install dependencies if needed
      if [ ! -d "node_modules" ]; then
        echo "Installing dependencies..."
        npm install
      fi

      # Build the application
      echo "Building application..."
      npm run build

      # Sync to S3
      echo "Deploying to S3..."
      aws s3 sync dist/ s3://${aws_s3_bucket.website.id}/ \
        --delete \
        --region ${var.aws_region} \
        --cache-control "public, max-age=31536000, immutable" \
        --exclude "index.html"

      # Upload index.html separately with no-cache
      aws s3 cp dist/index.html s3://${aws_s3_bucket.website.id}/index.html \
        --region ${var.aws_region} \
        --cache-control "no-cache, no-store, must-revalidate" \
        --metadata-directive REPLACE

      # Invalidate CloudFront cache
      echo "Invalidating CloudFront cache..."
      aws cloudfront create-invalidation \
        --distribution-id ${aws_cloudfront_distribution.website.id} \
        --paths "/*"

      echo "Deployment complete!"
    EOT
    working_dir = path.module
  }

  depends_on = [
    aws_s3_bucket.website,
    aws_s3_bucket_policy.website,
    aws_cloudfront_distribution.website
  ]
}
