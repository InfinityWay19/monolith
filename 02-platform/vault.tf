resource "helm_release" "vault" {
  name       = "vault"
  repository = "https://helm.releases.hashicorp.com"
  chart      = "vault"
  namespace  = kubernetes_namespace_v1.namespaces["vault"].metadata[0].name
  version    = "0.29.1"
  values     = [trimspace(file("${path.module}/values/vault.yml"))]
  wait       = false
}