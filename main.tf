# ============================================================
# ORCHESTRATEUR PRINCIPAL — TuzoStack
# On construit ici en ajoutant les modules étape par étape
# ============================================================

# -- Locals : valeurs calculées une fois, réutilisées partout --
# Analogie : des post-its qu'on colle au tableau avant de commencer
locals {
  # Récupère la config du bon environnement dans la map
  current_env = var.env_config[var.environment]
}

# ============================================================
# MODULE NETWORK — Réseau isolé par environnement
# ============================================================
module "network" {
  source = "./modules/network"

  project_name = var.project_name
  environment  = var.environment
}


# ============================================================
# MODULE APP — Container applicatif par environnement
# ============================================================
module "app" {
  source = "./modules/app"

  project_name = var.project_name
  environment  = var.environment

  # Récupère l'ID du réseau créé par le module network
  # Analogie : on donne au locataire la clé du bon couloir
  network_id  = module.network.network_id

  # Récupère la config de l'environnement actif depuis la map
  app_image   = local.current_env.app_image
  enable_logs = local.current_env.enable_logs
}

# ============================================================
# MODULE REVERSE-PROXY — Nginx devant l'app
# ============================================================
module "reverse_proxy" {
  source = "./modules/reverse-proxy"

  project_name = var.project_name
  environment  = var.environment
  network_id   = module.network.network_id

  # Port public selon l'env : 9000/9001/9002
  proxy_port = local.current_env.proxy_port

  # Alias DNS interne fourni par le module app
  app_alias  = module.app.app_alias
}
