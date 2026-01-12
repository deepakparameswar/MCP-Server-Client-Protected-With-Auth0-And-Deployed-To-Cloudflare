output "worker_url" {
  description = "URL of the deployed Cloudflare Worker"
  value       = "https://${var.worker_name}.${var.cloudflare_account_id}.workers.dev"
}

output "worker_name" {
  description = "Name of the deployed worker"
  value       = var.worker_name
}