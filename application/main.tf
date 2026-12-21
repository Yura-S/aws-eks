resource "helm_release" "game_2048" {
  name      = "game-2048"
  chart     = "${path.module}/2048-chart"
  namespace = "dev"

  create_namespace = true

  wait    = true
  timeout = 600
}
