# Declarations des variables
variable "image_name" {
  type       = string
}

variable "allowed_ports" {
  type       = list(number)
}