# ============================================================
# MODULE NETWORK — Variables
# ============================================================

variable "project_name" {
  description = "Nom du projet (préfixe du réseau)"
  type        = string
}

variable "environment" {
  description = "Environnement : dev, staging ou prod"
  type        = string
}