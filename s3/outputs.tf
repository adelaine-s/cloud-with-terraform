output "web_website_endpoint" {
    description = "HTTP endpoint of the static website"
    value = "http://${aws_s3_bucket_website_configuration.web.website_endpoint}"
}

output "assets_bucket_url" {
  value = "https://${aws_s3_bucket.assets.bucket_regional_domain_name}"
}