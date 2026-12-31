resource "aws_iam_role_policy_attachment" "admin" {
  role       = aws_iam_role.service.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
