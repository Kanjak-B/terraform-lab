# Declarations des variables
variable "image_name" {
  type       = string
}

variable "allowed_ports" {
  type       = map(number)
}

variable "environment" {
  type = string
}

variable "servers" {
  type = list(string)
}

variable "enable_database" {
  type = bool
}