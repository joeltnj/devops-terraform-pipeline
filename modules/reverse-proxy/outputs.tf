# ============================================================
# MODULE REVERSE-PROXY — Outputs
# ============================================================

output "proxy_container_name" {
  description = "Nom du container proxy"
  value       = docker_container.proxy_container.name
}

output "proxy_url" {
  description = "URL publique du proxy"
  value       = "http://148.113.46.145:${var.proxy_port}"
}