# Receipts service

Keeps customers' receipts in S3, with an index in DynamoDB. The Terraform is in `infra/`.

Open a pull request to change it. The check named `guardrails` has to pass before you can merge, and it tells you what to fix. After the merge the change goes to staging, then waits for approval before production.
