# Declarations des variables
variable "image_name" {
  type       = string
}

variable "allowed_ports" {
  type       = map(number)
}

variable "environment" {
  type       = map(string)
}

variable "services" {
  type = set(string)
}

variable "servers" {
  type = list(string)
}