# What the running service may do. It can read and add receipts, and nothing else.
data "aws_region" "current" {}

data "aws_iam_policy_document" "run_as_service" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "service" {
  name               = "receipts-${var.environment}"
  assume_role_policy = data.aws_iam_policy_document.run_as_service.json
  # The platform team's outer limit. The deployment is refused without it.
  permissions_boundary = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/guardrails-service-limit"
}

data "aws_iam_policy_document" "service" {
  statement {
    actions   = ["s3:GetObject", "s3:PutObject"]
    resources = ["${local.bucket_arn}/*"]
  }
  statement {
    actions   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:Query"]
    resources = ["arn:aws:dynamodb:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:table/receipts-${var.environment}"]
  }
}

resource "aws_iam_role_policy" "service" {
  name   = "receipts"
  role   = aws_iam_role.service.name
  policy = data.aws_iam_policy_document.service.json
}
