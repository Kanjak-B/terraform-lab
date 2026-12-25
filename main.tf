terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_container" "web" {
  name  = "terraform-nginx"
  image = var.image_name

  ports {
    internal = var.allowed_ports["internal"]
    external = var.allowed_ports["external"]
  }

  env = [
    "ENVIRONMENT=${var.environment["dev"]}"
  ]
}
