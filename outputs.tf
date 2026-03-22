output "instance_public_ip" {
  description = "EC2 instance's Public IP"
  value       = aws_instance.web.public_ip
}

output "instance_public_dns" {
  description = "EC2 instance's Public DNS"
  value       = aws_instance.web.public_dns
}

output "website_url" {
  description = "Application URL"
  value       = "http://${aws_instance.web.public_ip}"
}
