variable "qovery_api_token" {
  description = "Qovery API token for authentication"
  type        = string
  sensitive   = true
}

variable "qovery_organization_id" {
  description = "Qovery organization ID"
  type        = string
}

variable "qovery_environment_id" {
  description = "Qovery environment ID where ArgoCD will be deployed"
  type        = string
}

variable "argocd_name" {
  description = "Name of the ArgoCD deployment"
  type        = string
  default     = "argocd"
}

variable "argocd_description" {
  description = "Description of the ArgoCD deployment"
  type        = string
  default     = "ArgoCD continuous delivery tool"
}

variable "argocd_chart_version" {
  description = "ArgoCD Helm chart version"
  type        = string
  default     = "5.51.6"
}

variable "auto_deploy" {
  description = "Enable automatic deployment on changes"
  type        = bool
  default     = true
}

variable "timeout_sec" {
  description = "Deployment timeout in seconds"
  type        = number
  default     = 600
}
