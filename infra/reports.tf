# A copy of the data for the reporting team.
resource "aws_security_group" "reports" {
  name = "receipts-reports-${var.environment}"
}

resource "aws_vpc_security_group_ingress_rule" "reports" {
  security_group_id = aws_security_group.reports.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 5432
  to_port           = 5432
}

resource "aws_db_instance" "reports" {
  identifier                  = "receipts-reports-${var.environment}"
  engine                      = "postgres"
  instance_class              = "db.t4g.micro"
  allocated_storage           = 20
  username                    = "reports"
  manage_master_user_password = true
  publicly_accessible         = true
  skip_final_snapshot         = true
  vpc_security_group_ids      = [aws_security_group.reports.id]
}
