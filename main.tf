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
resource "docker_container" "web" {
  name  = "terraform-nginx"
  image = var.image_name
}
