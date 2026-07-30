variable "project_name" {
  type    = string
  default = "shopnaija"
}

variable "asg_name" {
  description = "Auto Scaling Group name to monitor"
  type        = string
}

variable "db_instance_id" {
  description = "RDS instance ID to monitor"
  type        = string
}

variable "alert_email" {
  description = "Email address to receive alarm notifications"
  type        = string
}