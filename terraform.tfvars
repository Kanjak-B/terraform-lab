# Definir les valeurs des variables

image_name = "nginx:latest"
allowed_ports = {
  internal = 80
  external = 8080
}
environment = {
  dev = "development"
  prod = "production"
}

services = [
  "frontend",
  "api",
  "database",
]

servers = [
  "web",
  "db",
  "api"
]