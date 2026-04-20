# ============================================================
# VARIABLES GLOBALES — Partagées par tous les modules
# ============================================================

# Nom du projet — préfixe toutes les ressources
# Analogie : le nom de famille que partagent tous les containers
variable "project_name" {
  description = "Nom du projet, préfixe toutes les ressources Docker"
  type        = string
  default     = "tuzostack"
}

# Environnement actif (surchargé par workspace ou tfvars)
variable "environment" {
  description = "Environnement cible : dev, staging ou prod"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "L'environnement doit être dev, staging ou prod."
  }
}

# Config par environnement — un objet complet par env
# Analogie : une fiche de configuration différente pour chaque chantier
variable "env_config" {
  description = "Configuration spécifique à chaque environnement"
  type = map(object({
    app_image      = string   # image Docker de l'app
    app_replicas   = number   # nb de containers app (info, Docker seul ne scale pas)
    proxy_port     = number   # port exposé du reverse proxy sur le VPS
    enable_logs    = bool     # activer les logs verbose
  }))

  default = {
    dev = {
      app_image    = "nginx:alpine"
      app_replicas = 1
      proxy_port   = 9000
      enable_logs  = true
    }
    staging = {
      app_image    = "nginx:alpine"
      app_replicas = 1
      proxy_port   = 9001
      enable_logs  = true
    }
    prod = {
      app_image    = "nginx:1.25"   # version fixe en prod, pas "latest"
      app_replicas = 1
      proxy_port   = 9002
      enable_logs  = false
    }
  }
}