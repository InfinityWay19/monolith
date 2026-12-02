provider "kubernetes" {
  config_path = data.terraform_remote_state.cluster.outputs.cluster_config_path
}

provider "helm" {
  kubernetes = {
    config_path = data.terraform_remote_state.cluster.outputs.cluster_config_path
  }
}