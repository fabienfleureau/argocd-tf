terraform {
  required_providers {
    qovery = {
      source  = "qovery/qovery"
      version = "~> 0.50.0"
    }
  }
  required_version = ">= 1.0"
}

provider "qovery" {
  token = var.qovery_api_token
}

# ArgoCD Helm deployment on Qovery
resource "qovery_helm" "argocd" {
  environment_id = var.qovery_environment_id
  name           = var.argocd_name

  source = {
    helm_repository = {
      repository = "https://argoproj.github.io/argo-helm"
      chart_name = "argo-cd"
      chart_version = var.argocd_chart_version
    }
  }

  # ArgoCD configuration values
  values_override = {
    set = [
      {
        key   = "server.service.type"
        value = "LoadBalancer"
      },
      {
        key   = "server.extraArgs[0]"
        value = "--insecure"
      }
    ]
    set_string = []
    set_json   = []
  }

  # Optional: Custom values file
  # values_override_file = file("${path.module}/argocd-values.yaml")

  # Deployment settings
  auto_deploy = var.auto_deploy
  timeout_sec = var.timeout_sec

  # Ports configuration
  ports = [
    {
      internal_port       = 8080
      external_port       = 80
      publicly_accessible = true
      protocol            = "HTTP"
      name                = "http"
    },
    {
      internal_port       = 8443
      external_port       = 443
      publicly_accessible = true
      protocol            = "HTTPS"
      name                = "https"
    }
  ]

  # Resource allocation
  cpu    = var.cpu_millicores
  memory = var.memory_mb

  # Allow cluster-wide resources (ArgoCD needs CRDs and cluster roles)
  allow_cluster_wide_resources = true

  depends_on = []
}
