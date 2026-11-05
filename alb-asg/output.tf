output "alb_dns_name" {
  description = "Open this in a browser"
  value       = "http://${aws_lb.this.dns_name}"
}

output "asg_name" {
  value = aws_autoscaling_group.this.name
}
