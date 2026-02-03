variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "vpc_id" {
  description = "The ID of the VPC where security groups will be created"
  type        = string
  default = "10.0.0.0/16"
  
}

locals { 
  cluster_name = "feb-eks-cluster-${var.environment}"
}

variable "cidr_blocks" {
  description = "List of CIDR blocks allowed for ingress"
  type        = list(string)
  default     = ["10.0.0.0/8","172.16.0.0/12","192.168.0.0/16"]
}