terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_container" "nginx" {
  name  = "terraform-nginx"
  image = "nginx:latest"
}
