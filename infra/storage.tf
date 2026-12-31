# Where the receipt files are kept.
data "aws_caller_identity" "current" {}

locals {
  bucket_name = "receipts-${var.environment}-${data.aws_caller_identity.current.account_id}"
  # Built from the name, because the real ARN is unknown until the bucket exists and an unknown policy can't be checked.
  bucket_arn = "arn:aws:s3:::${local.bucket_name}"
}

resource "aws_s3_bucket" "receipts" {
  bucket = local.bucket_name
}

resource "aws_s3_bucket_public_access_block" "receipts" {
  bucket                  = aws_s3_bucket.receipts.id
  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

resource "aws_s3_bucket_versioning" "receipts" {
  bucket = aws_s3_bucket.receipts.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "receipts" {
  bucket = aws_s3_bucket.receipts.id
  rule {
    id     = "delete-old-receipts"
    status = "Enabled"
    filter {}
    expiration {
      days = var.keep_receipts_days
    }
    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}

data "aws_iam_policy_document" "encrypted_connections_only" {
  statement {
    effect    = "Deny"
    actions   = ["s3:*"]
    resources = [local.bucket_arn, "${local.bucket_arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "receipts" {
  bucket = aws_s3_bucket.receipts.id
  policy = data.aws_iam_policy_document.encrypted_connections_only.json
}
