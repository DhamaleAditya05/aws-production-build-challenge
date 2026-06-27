# CPU Utilization Alarm
resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {

  alarm_name          = "HighCPUUtilization"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  alarm_description = "Alarm when CPU exceeds 80%"

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.web_asg.name
  }
}

# Status Check Alarm
resource "aws_cloudwatch_metric_alarm" "status_check_alarm" {

  alarm_name          = "InstanceStatusCheck"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "StatusCheckFailed"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Maximum"
  threshold           = 1

  alarm_description = "Alarm when EC2 status check fails"

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.web_asg.name
  }
}

resource "aws_cloudwatch_log_group" "system_logs" {
  name              = "/aws/ec2/system"
  retention_in_days = 30

  tags = {
    Name = "system-logs"
  }
}

resource "aws_cloudwatch_log_group" "nginx_logs" {
  name              = "/aws/ec2/nginx"
  retention_in_days = 30

  tags = {
    Name = "nginx-logs"
  }
}
