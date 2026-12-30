terraform {
  required_version = ">= 1.11"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # The pipeline supplies the bucket and the key.
  backend "s3" {}
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Service     = "receipts"
      Environment = var.environment
      Owner       = "payments-team"
    }
  }
}
