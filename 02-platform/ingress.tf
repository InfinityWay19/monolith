resource "helm_release" "nginx_ingress" {
  name       = "nginx-ingress"
  repository = "https://kubernetes.github.io/ingress-nginx"
  chart      = "ingress-nginx"
  namespace  = kubernetes_namespace_v1.namespaces["ingress-nginx"].metadata[0].name
  version    = "4.12.1"
  values     = [file("${path.module}/values/ingress.yml")]
}