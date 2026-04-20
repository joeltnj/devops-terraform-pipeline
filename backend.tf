# ============================================================
# BACKEND — Stockage du tfstate (remote simulé)
# En prod : remplacer "local" par "s3" ou "gcs"
# ============================================================

terraform {
  # backend local avec path dédié = simule un remote
  # Analogie : au lieu de ranger tes clés sur ta table (défaut),
  # tu les mets dans un tiroir fermé à clé (path dédié)
  backend "local" {
    path = "terraform.tfstate"
  }

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }

  required_version = ">= 1.0"
}

provider "docker" {
  # Connexion SSH au VPS OVH
  host = "ssh://joelt@148.113.46.145:22"
}