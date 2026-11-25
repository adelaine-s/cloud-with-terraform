resource "aws_s3_bucket" "assets" {
    bucket = "<bucket2-name>"

    tags = {
        Name = "<bucket2-name>"
        Purpose = "public assets"
    }
}

#aws_s3_bucket_ownership_controls = BucketOwnerEnforced (default)

#public access permissions
resource "aws_s3_bucket_public_access_block" "assets" {
    bucket = aws_s3_bucket.assets.id 

    block_public_acls       = true
    ignore_public_acls      = true
    block_public_policy     = false
    restrict_public_buckets = false
}

#bucket policy
resource "aws_s3_bucket_policy" "assets" {
  bucket = aws_s3_bucket.assets.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.assets.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.assets]
}