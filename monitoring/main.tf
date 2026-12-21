resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = "monitoring"
  }
}

resource "helm_release" "prometheus" {
  name       = "prometheus"
  repository = "oci://ghcr.io/prometheus-community/charts"
  chart      = "prometheus"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name

  values = [
    file("${path.module}/values/prometheus.yaml")
  ]
}

resource "helm_release" "grafana" {
  name       = "grafana"
  repository = "oci://ghcr.io/grafana-community/helm-charts"
  chart      = "grafana"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name

  values = [
    file("${path.module}/values/grafana.yaml")
  ]
}
resource "helm_release" "node_exporter" {
  name       = "node-exporter"
  repository = "oci://ghcr.io/prometheus-community/charts"
  chart      = "prometheus-node-exporter"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name

  values = [
    file("${path.module}/values/node-exporter.yaml")
  ]
}

resource "helm_release" "kube_state_metrics" {
  name       = "kube-state-metrics"
  repository = "oci://ghcr.io/prometheus-community/charts"
  chart      = "kube-state-metrics"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name

  values = [
    file("${path.module}/values/kube-state-metrics.yaml")
  ]
}
