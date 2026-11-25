#---bucket 1
resource "aws_s3_bucket" "web" {
    bucket = "<bucket1-name>"

    tags = {
        Name = "<bucket1-name>"
        Purpose = "public-website"
    }
}

#aws_s3_bucket_ownership_controls = BucketOwnerEnforced (default)

#block public access
resource "aws_s3_bucket_public_access_block" "web" {
    bucket = aws_s3_bucket.web.id 

    block_public_acls = true 
    ignore_public_acls = true 
    block_public_policy = false #required to attach public bucket policy
    restrict_public_buckets = false
}

#set static web hosting cofigurations
resource "aws_s3_bucket_website_configuration" "web" {
    bucket = aws_s3_bucket.web.id 

    index_document {
        suffix = "index.html"
    }

    error_document {
        key = "error.html"
    }
}

#cors configuration
resource "aws_s3_bucket_cors_configuration" "web" {
    bucket = aws_s3_bucket.web.id 

    cors_rule {
      allowed_headers = ["*"]
      allowed_methods = ["GET", "HEAD"]
      allowed_origins = ["*"]
      expose_headers = ["ETag"]
      max_age_seconds = 3000
    }
}

#bucket policy
resource "aws_s3_bucket_policy" "web" {
    bucket = aws_s3_bucket.web.id 

    policy = jsondecode({
        Version = "2012-10-17"
        Statement = [
            {
                Sid       = "PublicReadGetObject"
                Effect    = "Allow"
                Principal = "*"
                Action    = "s3:GetObject"
                Resource  = "${aws_s3_bucket.web.arn}/*"
            }
        ]
    })
    #public access block must be allowed before public policy is accepted
    depends_on = [aws_s3_bucket_public_access_block.web]
}
