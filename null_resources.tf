resource "null_resource" "server" {
  for_each = toset(var.servers)

  triggers = {
    name = each.value
  }
}

resource "null_resource" "production_only" {
  count = var.environment == "prod" ? 1 : 0

  triggers = {
    environment = var.environment
  }
}