# Terraformulous

Infrastructure manager for personal projects. Terraformulous uses Terraform to manage the infrastructure behind them as code, including:

- **DNS**: records and zones
- **Repositories**: source code hosting and its settings
- **Deployment and hosting**: the platforms the projects run on

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install)
- API credentials for each provider you manage

## Configuration

Provider credentials and environment-specific values go in `terraform.tfvars`. That file is git-ignored and must never be committed. Prefer exporting credentials as environment variables where a provider supports it.

## Usage

```sh
terraform init
terraform plan
terraform apply
```
