# Private S3 Bucket
resource "aws_s3_bucket" "private_bucket" {
  bucket = var.bucket_name

  tags = {
    Name = "assignment-private-bucket"
  }
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "private_bucket_block" {
  bucket = aws_s3_bucket.private_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
