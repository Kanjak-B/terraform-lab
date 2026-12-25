resource "null_resource" "service" {
  for_each = var.services

  triggers = {
    name = each.value
  }
}