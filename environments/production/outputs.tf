output "cluster_id" {
  value = module.eks_cluster.cluster_id
  description = "EKS cluster ID"
}

output "cluster_endpoint" {
    value = module.eks_cluster.cluster_endpoint
    description = "EKS cluster endpoint"
  
}

output "oidc_provider_arn" {
    value       = module.eks_cluster.oidc_provider_arn
    description = "ARN of the OIDC provider for the EKS cluster"
  
}


