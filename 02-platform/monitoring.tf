resource "helm_release" "monitoring" {
  name       = "monitoring"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = kubernetes_namespace_v1.namespaces["monitoring"].metadata[0].name
  version    = "94.4.0"
  values     = [file("${path.module}/values/monitoring.yml")]
  timeout    = 600
}