provider "aws" {
  region     = "eu-north-1"
  access_key = "**"
  secret_key = "**"
}

resource "aws_cloudwatch_log_group" "lab11_logs" {
  name              = "/az104/11/logs/sneakhokage"
  retention_in_days = 7
}

resource "aws_cloudwatch_metric_alarm" "lab11_alarm" {
  alarm_name          = "az104-11-cpu-alarm-sneakhokage"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Monitor EC2 CPU utilization"
}