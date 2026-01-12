# Terraform Deployment for Todos API

This directory contains Terraform configuration to deploy the Todos API to Cloudflare Workers.

## Prerequisites

1. [Terraform](https://www.terraform.io/downloads.html) installed
2. Cloudflare account with API token
3. Node.js and npm installed (for building the worker)

## Setup

1. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` with your actual values:
   - `cloudflare_api_token`: Create at https://dash.cloudflare.com/profile/api-tokens
   - `cloudflare_account_id`: Found in Cloudflare dashboard sidebar
   - `auth0_domain`: Your Auth0 tenant domain
   - `auth0_audience`: Your Auth0 API audience

## Deployment

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Plan the deployment:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

## Custom Domain (Optional)

To use a custom domain:

1. Set `cloudflare_zone_id` in `terraform.tfvars`
2. Set `custom_domain` to your desired domain
3. Run `terraform apply`

## Cleanup

To destroy the infrastructure:
```bash
terraform destroy
```

## Notes

- The worker is built automatically before deployment
- Secrets are managed securely through Terraform variables
- The worker URL will be output after successful deployment