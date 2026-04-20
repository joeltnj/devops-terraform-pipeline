# ============================================================
# OUTPUTS GLOBAUX — Récapitulatif de l'infra déployée
# Affichés après chaque apply, utiles pour le debug et les CI/CD
# ============================================================

output "stack_summary" {
  description = "Récapitulatif complet de la stack déployée"
  value = {
    environment    = var.environment
    network        = module.network.network_name
    app_container  = module.app.container_name
    proxy_url      = module.reverse_proxy.proxy_url
    health_check   = "${module.reverse_proxy.proxy_url}/health"
  }
}