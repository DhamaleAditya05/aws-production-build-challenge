resource "aws_budgets_budget" "monthly_budget" {
  name         = "production-budget"
  budget_type  = "COST"
  limit_amount = "70"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator = "GREATER_THAN"
    threshold           = 80
    threshold_type      = "PERCENTAGE"

    notification_type = "ACTUAL"

    subscriber_email_addresses = [
      "user@example.com"
    ]
  }
}
