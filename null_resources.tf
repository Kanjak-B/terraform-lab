resource "null_resource" "server" {
  for_each = toset(var.servers)

  triggers = {
    name = each.value
  }
}