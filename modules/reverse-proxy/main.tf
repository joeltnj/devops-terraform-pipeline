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
# MODULE REVERSE-PROXY — Nginx devant l'app
# Analogie : le réceptionniste qui redirige les visiteurs
# ============================================================

# -- Génère la config nginx depuis le template --
# templatefile() lit le .tpl et remplace les variables
locals {
  nginx_config = templatefile(
    "${path.module}/templates/nginx.conf.tpl",
    {
      environment = var.environment
      app_alias   = var.app_alias  # "app" → DNS Docker interne
    }
  )
}

# -- Image Nginx officielle --
resource "docker_image" "nginx_image" {
  name         = "nginx:alpine"
  keep_locally = true
}

# -- Container reverse proxy --
resource "docker_container" "proxy_container" {
  # Nom explicite : tuzostack-dev-proxy, tuzostack-prod-proxy...
  name  = "${var.project_name}-${var.environment}-proxy"
  image = docker_image.nginx_image.image_id

  # Port public : 9000 (dev) / 9001 (staging) / 9002 (prod)
  ports {
    internal = 80           # port interne nginx
    external = var.proxy_port  # port exposé sur le VPS
  }

  # Même réseau que l'app → peut résoudre l'alias "app"
  networks_advanced {
    name = var.network_id
  }

  # Injecte la config nginx générée depuis le template
  # Analogie : on glisse les instructions au réceptionniste avant son service
  upload {
    content = local.nginx_config
    file    = "/etc/nginx/nginx.conf"
  }

  restart = "unless-stopped"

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