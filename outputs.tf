output "argocd_id" {
  description = "The ID of the ArgoCD Helm deployment"
  value       = qovery_helm.argocd.id
}

output "argocd_name" {
  description = "The name of the ArgoCD deployment"
  value       = qovery_helm.argocd.name
}

output "argocd_status" {
  description = "The deployment status of ArgoCD"
  value       = qovery_helm.argocd.state
}

output "argocd_external_host" {
  description = "External host for accessing ArgoCD"
  value       = qovery_helm.argocd.external_host
}

output "argocd_internal_host" {
  description = "Internal host for accessing ArgoCD"
  value       = qovery_helm.argocd.internal_host
}
