variable "namespaces" {
  description = "Namespace to create"
  type        = set(string)
  default     = ["ingress-nginx", "jenkins", "vault", "external-secrets", "monitoring", "app"]
}
