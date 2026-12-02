resource "helm_release" "jenkins" {
  name       = "jenkins"
  repository = "https://charts.jenkins.io"
  chart      = "jenkins"
  namespace  = kubernetes_namespace_v1.namespaces["jenkins"].metadata[0].name
  version    = "5.14.8"
  values     = [file("${path.module}/values/jenkins.yml")]
  timeout    = 600
  replace    = true
}