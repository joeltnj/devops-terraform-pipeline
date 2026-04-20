# ============================================================
# MODULE NETWORK — Réseau Docker isolé par environnement
# Analogie : chaque env a son propre couloir privé,
# les containers d'autres envs ne peuvent pas y entrer
# ============================================================

# ============================================================
# PROVIDER — Déclaration obligatoire pour kreuzwerker/docker
# ============================================================
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# -- Réseau principal de l'environnement --
resource "docker_network" "env_network" {
  # Nom explicite : tuzostack-dev-network, tuzostack-prod-network...
  name = "${var.project_name}-${var.environment}-network"

  # driver bridge = réseau local sur la machine (défaut Docker)
  driver = "bridge"

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}