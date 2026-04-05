output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "EC2 instance Public IP"
  value       = aws_instance.web.public_ip
}

output "instance_public_dns" {
  description = "EC2 instance Public DNS"
  value       = aws_instance.web.public_dns
}

output "website_url" {
  description = "Application URL"
  value       = "http://${aws_instance.web.public_ip}"
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.network.public_subnet_id
}

output "security_group_id" {
  description = "Security group ID"
  value       = aws_security_group.web.id
}
