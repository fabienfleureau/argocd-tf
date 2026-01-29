# ArgoCD Deployment with Qovery Terraform Provider

This Terraform project deploys ArgoCD to a Kubernetes cluster managed by Qovery using the Qovery Terraform provider.

## Prerequisites

1. **Qovery Account**: Active Qovery account with a cluster and environment set up
2. **Terraform**: Version >= 1.0 installed
3. **Qovery API Token**: Generate from [Qovery Console](https://console.qovery.com/platform/organization/api-tokens)

## Quick Start

### 1. Configure Variables

Copy the example variables file and fill in your values:

```bash
cp terraform.tfvars.example qovery.tfvars
# Or use: make setup
```

Edit `qovery.tfvars` and set:
- `qovery_api_token`: Your Qovery API token
- `qovery_environment_id`: Your Qovery environment ID

To find your environment ID:
- Go to your environment in Qovery Console
- The ID is in the URL: `https://console.qovery.com/organization/{org}/project/{project}/environment/{environment_id}`
- Or use the Qovery CLI: `qovery environment list`

### 2. Initialize Terraform

```bash
make init
# Or: terraform init
```

### 3. Review the Plan

```bash
make plan
# Or: terraform plan -var-file=qovery.tfvars
```

### 4. Deploy ArgoCD

```bash
make apply
# Or: terraform apply -var-file=qovery.tfvars
```

### 5. Access ArgoCD

After deployment, retrieve the ArgoCD URL:

```bash
terraform output argocd_external_host
```

Get the initial admin password from the Kubernetes cluster:

```bash
# Using kubectl (if you have cluster access)
kubectl -n <namespace> get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
```

Default credentials:
- Username: `admin`
- Password: Retrieved from the secret above

## Configuration

### Resource Allocation

Adjust CPU and memory in `qovery.tfvars`:

```hcl
cpu_millicores = 1000  # 1 CPU core
memory_mb      = 2048  # 2 GB RAM
```

### Custom ArgoCD Values

Create an `argocd-values.yaml` file for custom Helm values, then uncomment the values_override_file line in `main.tf`:

```yaml
# argocd-values.yaml
server:
  replicas: 2
  resources:
    limits:
      cpu: 500m
      memory: 512Mi
repoServer:
  replicas: 2
redis:
  enabled: true
```

### ArgoCD Chart Version

Update the chart version in `qovery.tfvars`:

```hcl
argocd_chart_version = "5.51.6"  # Check https://artifacthub.io/packages/helm/argo/argo-cd for versions
```

## Outputs

After deployment, the following information is available:

```bash
terraform output argocd_id              # Deployment ID
terraform output argocd_name            # Deployment name
terraform output argocd_status          # Current status
terraform output argocd_external_host   # External URL
terraform output argocd_internal_host   # Internal URL
```

## Updating ArgoCD

To update ArgoCD configuration or version:

1. Modify `qovery.tfvars` or `main.tf`
2. Run `terraform plan` to review changes
3. Apply with `terraform apply`

## Destroying Resources

To remove the ArgoCD deployment:

```bash
terraform destroy
```

## Troubleshooting

### Authentication Issues

If you get authentication errors:
- Verify your API token is correct
- Check token hasn't expired
- Ensure token has proper permissions

### Deployment Timeouts

If deployment times out:
- Increase `timeout_sec` in `qovery.tfvars`
- Check cluster has sufficient resources
- Review Qovery console for deployment logs

### Resource Constraints

If pods fail to start:
- Increase `cpu_millicores` and `memory_mb`
- Check cluster node capacity
- Review pod events in Qovery console

## Documentation

- [Qovery Terraform Provider](https://registry.terraform.io/providers/qovery/qovery/latest/docs)
- [ArgoCD Helm Chart](https://artifacthub.io/packages/helm/argo/argo-cd)
- [Qovery Documentation](https://hub.qovery.com)

## License

This project is provided as-is for deploying ArgoCD on Qovery.
