variable "subscription_id" {
  type        = string
  description = "Azure subscription id used by the AzureRM provider"
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "location_abbreviation" {
  type    = string
  default = "weu"
}

variable "product" {
  type    = string
  default = "politech-krak"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "owner" {
  type    = string
  default = "Maciej Borowy"
}

variable "acr_login_server" {
  type = string
}

variable "acr_admin_username" {
  type = string
}

variable "acr_admin_password" {
  type = string
}