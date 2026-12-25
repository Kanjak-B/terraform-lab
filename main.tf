terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Declarations des variables
variable "image_name" {
  type       = string
}

variable "container_port" {
  type       = number
}

variable "environment" {
  type       = string
}
resource "docker_container" "web" {
  name  = "terraform-nginx"
  image = var.image_name
  ports {
    internal = var.container_port
    external = var.container_port
  }
  env = [
    "ENV=${var.environment}"
  ]
}
