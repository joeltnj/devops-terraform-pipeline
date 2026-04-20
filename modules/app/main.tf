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

# ============================================================
# MODULE APP — Container applicatif
# Analogie : le locataire qui s'installe dans son couloir réseau
# ============================================================

# -- Pull de l'image --
resource "docker_image" "app_image" {
  # ex: nginx:alpine ou nginx:1.25 selon l'env
  name         = var.app_image
  keep_locally = true  # ne pas supprimer l'image au destroy
}

# -- Container applicatif --
resource "docker_container" "app_container" {
  # Nom explicite : tuzostack-dev-app, tuzostack-prod-app...
  name  = "${var.project_name}-${var.environment}-app"
  image = docker_image.app_image.image_id

  # Connecté au réseau de son environnement uniquement
  networks_advanced {
    name = var.network_id
  }

  # Alias réseau = nom DNS interne utilisé par le reverse proxy
  # Analogie : le surnom que le proxy utilise pour appeler l'app
  networks_advanced {
    name    = var.network_id
    aliases = ["app"]  # le proxy appellera "http://app:80"
  }

  # Logs verbose en dev/staging, désactivés en prod
  log_driver = var.enable_logs ? "json-file" : "none"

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

  # Redémarre automatiquement si le container crash
  restart = "unless-stopped"
}