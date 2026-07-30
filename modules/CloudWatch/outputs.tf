output "sns_topic_arn" {
  description = "ARN of the SNS topic used for alarm notifications"
  value       = aws_sns_topic.alerts.arn
}

output "ec2_cpu_alarm_name" {
  description = "Name of the EC2 CPU alarm"
  value       = aws_cloudwatch_metric_alarm.ec2_cpu.alarm_name
}

output "rds_cpu_alarm_name" {
  description = "Name of the RDS CPU alarm"
  value       = aws_cloudwatch_metric_alarm.rds_cpu.alarm_name
}

output "asg_health_alarm_name" {
  description = "Name of the ASG instance health alarm"
  value       = aws_cloudwatch_metric_alarm.asg_health.alarm_name
}