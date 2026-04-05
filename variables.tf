variable "aws_region" {
  description = "AWS region where the resources will be created"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "vtromel-ec2-nginx"
}

variable "environment" {
  description = "Project environment"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Responsible for the project"
  type        = string
  default     = "Vinicius"
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Subnet availability zone"
  type        = string
  default     = "us-east-2a"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed for SSH"
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "terraform-key"
}
