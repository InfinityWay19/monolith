resource "helm_release" "eso" {
  name       = "external-secrets"
  repository = "https://charts.external-secrets.io"
  chart      = "external-secrets"
  namespace  = kubernetes_namespace_v1.namespaces["external-secrets"].metadata[0].name
  version    = "0.14.3"
  values     = [file("${path.module}/values/external-secrets.yml")]
}