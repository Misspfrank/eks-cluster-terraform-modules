output "cluster_id" {
  value = module.eks.cluster_id
  description = "EKS cluster ID"
}

output "cluster_endpoint" {
    value = module.eks.cluster_endpoint
    description = "EKS cluster endpoint"
  
}

output "oidc_provider_arn" {
    value       = module.eks.oidc_provider_arn
    description = "ARN of the OIDC provider for the EKS cluster"
  
}

output "cluster_security_group_id" {
  description = "Security group ID attached to the EKS control plane"
  value       = module.eks.cluster_security_group_id
}

