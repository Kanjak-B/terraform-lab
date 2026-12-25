output "my_allowed_ports" {
  value = var.allowed_ports
}

output "my_environment" {
  value = var.environment["dev"]
}

output "unique_services" {
  value = toset(var.services)
}