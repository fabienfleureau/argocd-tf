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

# Helm repository for ArgoCD
resource "qovery_helm_repository" "argo" {
  organization_id       = var.qovery_organization_id
  name                  = "argo"
  kind                  = "OCI_DOCKER_HUB"
  url                   = "https://argoproj.github.io/argo-helm"
  description           = "ArgoCD Helm repository"
  skip_tls_verification = false
}

# ArgoCD Helm deployment on Qovery
resource "qovery_helm" "argocd" {
  environment_id = var.qovery_environment_id
  name           = var.argocd_name
  description    = var.argocd_description

  source = {
    helm_repository = {
      helm_repository_id = qovery_helm_repository.argo.id
      chart_name         = "argo-cd"
      chart_version      = var.argocd_chart_version
    }
  }

  # ArgoCD configuration values
  values_override = {
    set = {
      "server.service.type" = "LoadBalancer"
      "server.extraArgs[0]" = "--insecure"
    }
    set_string = {}
    set_json   = {}
  }

  # Optional: Custom values file
  # values_override_file = file("${path.module}/argocd-values.yaml")

  # Deployment settings
  auto_deploy = var.auto_deploy
  timeout_sec = var.timeout_sec

  # Ports configuration
  ports = {
    http = {
      service_name        = "argocd-server"
      internal_port       = 8080
      external_port       = 80
      publicly_accessible = true
      protocol            = "HTTP"
    }
    https = {
      service_name        = "argocd-server"
      internal_port       = 8443
      external_port       = 443
      publicly_accessible = true
      protocol            = "HTTP"
    }
  }

  # Allow cluster-wide resources (ArgoCD needs CRDs and cluster roles)
  allow_cluster_wide_resources = true

  depends_on = [qovery_helm_repository.argo]
}
