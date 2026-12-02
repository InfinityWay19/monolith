resource "kubernetes_namespace_v1" "namespaces" {
  for_each = var.namespaces
  metadata {
    name = each.value

    labels = {
      name       = each.value
      managed-by = "terraform"
    }
  }
}