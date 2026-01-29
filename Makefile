.PHONY: help init plan apply destroy fmt validate clean

help: ## Show this help message
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

init: ## Initialize Terraform
	terraform init

plan: ## Show deployment plan
	terraform plan -var-file=qovery.tfvars

apply: ## Deploy ArgoCD
	terraform apply -var-file=qovery.tfvars

destroy: ## Destroy ArgoCD deployment
	terraform destroy -var-file=qovery.tfvars

fmt: ## Format Terraform files
	terraform fmt -recursive

validate: ## Validate Terraform configuration
	terraform validate

clean: ## Clean Terraform state and cache
	rm -rf .terraform/
	rm -f .terraform.lock.hcl
	rm -f terraform.tfstate
	rm -f terraform.tfstate.backup

setup: ## Setup configuration from example
	@if [ ! -f qovery.tfvars ]; then \
		cp terraform.tfvars.example qovery.tfvars; \
		echo "Created qovery.tfvars from example. Please edit with your values."; \
	else \
		echo "qovery.tfvars already exists."; \
	fi

check: fmt validate ## Format and validate configuration
