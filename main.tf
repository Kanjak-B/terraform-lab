terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Variables
variable "image_name" {
  type       = string
  default    = "nginx:latest"
}

variable "container_port" {
  type       = number
  default    = 80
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
