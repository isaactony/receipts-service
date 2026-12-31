# One row per receipt, so the shop can find a customer's receipts without listing the bucket.
resource "aws_dynamodb_table" "receipts" {
  name                        = "customer-receipts-${var.environment}"
  billing_mode                = "PAY_PER_REQUEST"
  hash_key                    = "customer_id"
  range_key                   = "receipt_id"
  deletion_protection_enabled = var.environment == "production"

  attribute {
    name = "customer_id"
    type = "S"
  }
  attribute {
    name = "receipt_id"
    type = "S"
  }
  point_in_time_recovery {
    enabled = true
  }
}
