# ============================================================
# MODULE NETWORK — Outputs
# Ces valeurs sont consommées par les modules app et proxy
# ============================================================

# ID du réseau — utilisé pour y connecter les containers
output "network_id" {
  description = "ID du réseau Docker de l'environnement"
  value       = docker_network.env_network.id
}

# Nom du réseau — utile pour les logs et le debug
output "network_name" {
  description = "Nom lisible du réseau Docker"
  value       = docker_network.env_network.name
}