variable "environment" {
  description = "Which copy of the service this is"
  type        = string
  validation {
    condition     = contains(["staging", "production"], var.environment)
    error_message = "Use staging or production."
  }
}

variable "keep_receipts_days" {
  description = "How long a receipt is kept before it is deleted"
  type        = number
}
