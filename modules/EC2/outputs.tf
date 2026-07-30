output "launch_template_id" {
  value = aws_launch_template.app.id
}

output "asg_name" {
  value = aws_autoscaling_group.app.name
}

output "alb_dns_name" {
  description = "The DNS name to access the app"
  value       = aws_lb.app.dns_name
}