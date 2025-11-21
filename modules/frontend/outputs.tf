output "bucket" {
  value       = aws_s3_bucket.site.id
  description = "S3 bucket name for the static site."
}

output "distribution_domain_name" {
  value       = aws_cloudfront_distribution.cdn.domain_name
  description = "CloudFront distribution domain."
}

output "distribution_id" {
  value       = aws_cloudfront_distribution.cdn.id
  description = "CloudFront distribution ID."
}
