variable "qovery_api_token" {
  description = "Qovery API token for authentication"
  type        = string
  sensitive   = true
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

variable "cpu_millicores" {
  description = "CPU allocation in millicores"
  type        = number
  default     = 500
}

variable "memory_mb" {
  description = "Memory allocation in MB"
  type        = number
  default     = 512
}

variable "custom_values_file" {
  description = "Path to custom ArgoCD values YAML file (optional)"
  type        = string
  default     = ""
}
