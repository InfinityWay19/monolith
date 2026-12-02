output "cluster_name" {
  value       = kind_cluster.default.name
  description = "Cluster name, pretty simple."
}

output "cluster_endpoint" {
  value       = kind_cluster.default.endpoint
  description = "Kubernetes API server endpoint"
}

output "cluster_config_path" {
  value       = kind_cluster.default.kubeconfig_path
  description = "Path to the kubeconfig file of Kind cluster"
}