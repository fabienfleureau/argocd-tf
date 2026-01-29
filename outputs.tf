output "argocd_id" {
  description = "The ID of the ArgoCD Helm deployment"
  value       = qovery_helm.argocd.id
}

output "argocd_name" {
  description = "The name of the ArgoCD deployment"
  value       = qovery_helm.argocd.name
}

output "helm_repository_id" {
  description = "The ID of the Helm repository"
  value       = qovery_helm_repository.argo.id
}
