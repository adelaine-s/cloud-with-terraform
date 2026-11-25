output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

output "ec2_web_url" {
  description = "Open this in a browser once the instance finishes booting"
  value       = "http://${aws_instance.web.public_dns}"
}
