# block public access to S3 for the whole account
# stops buckets being made public by accident (one of the most common cloud data leaks)
resource "aws_s3_account_public_access_block" "this" {
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
