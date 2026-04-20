# ============================================================
# MODULE REVERSE-PROXY — Variables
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
  description = "ID du réseau Docker (même réseau que l'app)"
  type        = string
}

variable "proxy_port" {
  description = "Port public exposé sur le VPS"
  type        = number
}

variable "app_alias" {
  description = "Alias DNS interne de l'app (fourni par module app)"
  type        = string
}