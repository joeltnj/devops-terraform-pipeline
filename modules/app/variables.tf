# ============================================================
# MODULE APP — Variables
# ============================================================

variable "project_name" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
}

variable "environment" {
  description = "Environnement : dev, staging ou prod"
  type        = string
}

variable "network_id" {
  description = "ID du réseau Docker (fourni par le module network)"
  type        = string
}

variable "app_image" {
  description = "Image Docker à déployer"
  type        = string
}

variable "enable_logs" {
  description = "Activer les logs verbose sur le container"
  type        = bool
  default     = true
}