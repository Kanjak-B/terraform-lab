resource "null_resource" "service" {
  for_each = var.services

  triggers = {
    name = each.value
  }
}

resource "null_resource" "server" {
  count = length(var.servers)

  triggers = {
    name = var.servers[count.index]
  }
}