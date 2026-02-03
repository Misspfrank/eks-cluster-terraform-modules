variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "vpc_id" {
  description = "The ID of the VPC where resources will be deployed"
  type        = string
 
}

variable "k8s_version" {
    default = "1.27"
    description = "The Kubernetes version for the EKS cluster"
  
}

variable "aws_region" {
    description = "The AWS region to deploy resources in"
    type        = string
    default     = "us-east-1"
}

locals { 
  cluster_name = "feb-eks-cluster-${var.environment}"
}

variable "cidr_blocks" {
  description = "List of CIDR blocks allowed for ingress"
  type        = list(string)
  default     = ["0.0.0.0/0"]  # Open to all by default, input office/puclic IPs as needed for restricted access
}

variable "subnet_ids" {
  description = "List of subnet IDs for the EKS cluster"
  type        = list(string)
}