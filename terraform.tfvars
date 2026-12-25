# Definir les valeurs des variables

image_name = "nginx:latest"
allowed_ports = {
  internal = 80
  external = 8080
}

environment = "prod"

servers = [
  "web",
  "db",
  "api"
]

enable_database = true