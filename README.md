# Production-Grade EKS Cluster with Terraform

![Project Banner](./images/eks-banner.png)

## Table of Contents

- [Project Overview](#project-overview)  
- [Architecture](#architecture)  
- [Terraform Modules](#terraform-modules)  
- [Infrastructure Components](#infrastructure-components)  
- [Deployment Steps](#deployment-steps)  
- [Challenges & Resolutions](#challenges--resolutions)  
- [Future Enhancements](#future-enhancements)  
- [References](#references)  

---

## Project Overview

This project demonstrates the deployment of a **production-grade Amazon EKS cluster** using **Terraform modules**. It includes:

- A custom **VPC** with public and private subnets  
- **NAT gateways** and Internet Gateway for connectivity  
- **Security groups** for control plane and worker nodes  
- **Managed node groups** with support for **SPOT and ON_DEMAND instances**  
- **IRSA** (IAM Roles for Service Accounts) enabled for Kubernetes controllers  
- Full infrastructure codified for reproducibility and modularity  

This setup is designed to reflect **best practices** for high availability and scalability in a production environment.

---

## Architecture

![EKS Architecture](./images/eks-architecture.png)

**Architecture Description:**

1. **VPC Layer**  
   - 3 public subnets, 3 private subnets across 3 availability zones  
   - Internet Gateway attached for public subnets  
   - NAT Gateways for private subnets  

2. **EKS Control Plane**  
   - Managed by AWS  
   - Security group with restricted access  
   - Private endpoint access for secure communication  

3. **Worker Nodes**  
   - Managed Node Groups  
   - Mix of ON_DEMAND and SPOT capacity  
   - Nodes deployed in private subnets  

4. **Networking & Security**  
   - Subnet tagging for ELB and internal load balancers  
   - Flow logs enabled for audit and monitoring  

5. **IAM & IRSA**  
   - Service accounts mapped to IAM roles for Kubernetes controllers  

---

## Terraform Modules

The project is organized into reusable modules:

| Module          | Purpose                                               |
|-----------------|-------------------------------------------------------|
| `vpc`           | Creates VPC, public/private subnets, NAT gateways, and security groups |
| `eks_cluster`   | Deploys EKS cluster with managed node groups and IRSA |
| `security_group`| Exports key IDs, endpoints, and ARNs for downstream use |

---

## Infrastructure Components

- **VPC**: `10.10.0.0/16`  
- **Public Subnets**: `10.10.101.0/24`, `10.10.102.0/24`, `10.10.103.0/24`  
- **Private Subnets**: `10.10.1.0/24`, `10.10.2.0/24`, `10.10.3.0/24`  
- **NAT Gateways**: One per AZ  
- **Security Groups**: Control plane SG, Worker node SG  
- **EKS Node Groups**:  
  - Min: 2, Max: 4, Desired: 2  
  - Instance types: `t3.medium` (ON_DEMAND), `t3.large` (SPOT optional)  
- **Flow Logs**: Enabled on VPC  

---

## Deployment Steps

1. Clone the repository:

git clone <repo-url>
cd eks-cluster


2. Initialize Terraform modules:

terraform init

3. Validate Terraform configuration:

terraform validate

4. Review planned changes:

terraform plan

5. Apply the infrastructure:

terraform apply

6. Verify outputs:

terraform output

## Challenges & resolutions 
| Challenge                                | Resolution                                                                                                                          |
| ---------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| **Backend S3/DynamoDB lock issues**      | Corrected error in the naming of the DynamoDB_table - terraform_lock.               |
| **Interactive prompts for `subnet_ids`** | Passed `subnet_ids` dynamically from VPC module outputs into EKS module to remove manual input.                                     |
| **Module boundary references**           | Fixed errors like `module.eks_cluster.*` by referencing **child modules** correctly (`module.eks.*`) and exposing outputs properly. |
| **Output naming mistakes**               | Standardized snake_case naming for all module outputs and aligned usage in root module.                                             |
| **Cluster IAM roles / IRSA setup**       | Enabled `enable_irsa = true` and configured service accounts for managed controllers to avoid manual role creation.                 |

## Future Enhancements

- Add KMS encryption for EBS volumes and secrets

- Integrate VPC endpoints for private EKS connectivity

- Implement ALB Ingress Controller with IRSA

- Enable Karpenter for dynamic node scaling

- Add CI/CD automation for Terraform using GitHub Actions or CodePipeline

References

- Terraform AWS Provider -https://registry.terraform.io/providers/hashicorp/aws/latest/docs

- terraform-aws-modules/eks - https://registry.terraform.io/modules/terraform-aws-modules/eks/aws/latest

- EKS Best Practices - https://aws.github.io/aws-eks-best-practices/
