variable "subscription_id" {
  type = string
}

variable "location" {
  type    = string
  default = "East US"
}

variable "resource_group" {
  type    = string
  default = "gac-platform-rg"
}

variable "cluster_name" {
  type    = string
  default = "gac-platform-aks"
}

variable "acr_name" {
  type    = string
  default = "gacplatformacr"
}