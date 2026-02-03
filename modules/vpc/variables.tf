variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "private_subnets" {
  description = "Private subnet CIDRs (one per AZ)"
  type        = list(string)

  default = [
    "10.10.1.0/24",
    "10.10.2.0/24",
    "10.10.3.0/24",
  ]

  validation {
    condition     = length(var.private_subnets) >= 3
    error_message = "At least 3 private subnets are required for production EKS."
  }
}

variable "public_subnets" {
  description = "Public subnet CIDRs (one per AZ)"
  type        = list(string)

  default = [
    "10.10.101.0/24",
    "10.10.102.0/24",
    "10.10.103.0/24",
  ]

  validation {
    condition     = length(var.public_subnets) == length(var.private_subnets)
    error_message = "Number of public subnets must match number of private subnets."
  }
}

variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}