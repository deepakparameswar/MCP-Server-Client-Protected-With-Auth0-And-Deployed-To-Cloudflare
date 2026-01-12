terraform {
  required_version = ">= 1.0"
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

resource "null_resource" "deploy_worker" {
  triggers = {
    src_hash = filemd5("${path.module}/../src/index.ts")
    config_hash = filemd5("${path.module}/../wrangler.jsonc")
  }

  provisioner "local-exec" {
    command = "npx wrangler deploy --name ${var.worker_name}"
    working_dir = "${path.module}/.."
    environment = {
      CLOUDFLARE_API_TOKEN = var.cloudflare_api_token
      CLOUDFLARE_ACCOUNT_ID = var.cloudflare_account_id
    }
  }
}

resource "cloudflare_workers_secret" "auth0_domain" {
  account_id  = var.cloudflare_account_id
  script_name = var.worker_name
  name        = "AUTH0_DOMAIN"
  secret_text = var.auth0_domain
  depends_on  = [null_resource.deploy_worker]
}

resource "cloudflare_workers_secret" "auth0_audience" {
  account_id  = var.cloudflare_account_id
  script_name = var.worker_name
  name        = "AUTH0_AUDIENCE"
  secret_text = var.auth0_audience
  depends_on  = [null_resource.deploy_worker]
}

