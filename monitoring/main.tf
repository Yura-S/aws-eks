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
