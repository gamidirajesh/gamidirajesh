resource "aws_cloudwatch_log_group" "logs" {
  name              = "/aws/ephemeral-asg/${var.asg_name}"
  retention_in_days = 14
}
