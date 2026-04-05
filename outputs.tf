output "instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "EC2 instance Public IP"
  value       = module.compute.instance_public_ip
}

output "instance_public_dns" {
  description = "EC2 instance Public DNS"
  value       = module.compute.instance_public_dns
}

output "website_url" {
  description = "Application URL"
  value       = "http://${module.compute.instance_public_ip}"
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
  value       = module.security.security_group_id
}
