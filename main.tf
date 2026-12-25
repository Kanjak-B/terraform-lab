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
    internal = var.allowed_ports[0]
    external = var.allowed_ports[2]
  }
}
