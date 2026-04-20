# ============================================================
# MODULE APP — Outputs
# Consommés par le module reverse-proxy
# ============================================================

# Nom du container — pour les logs et le debug
output "container_name" {
  description = "Nom du container applicatif"
  value       = docker_container.app_container.name
}

# Alias réseau — utilisé par le proxy pour router les requêtes
output "app_alias" {
  description = "Alias DNS interne du container dans le réseau Docker"
  value       = "app"  # correspond à l'alias déclaré dans networks_advanced
}