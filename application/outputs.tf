output "application_name" {
  description = "Helm release name"
  value       = helm_release.game_2048.name
}

output "application_namespace" {
  description = "Kubernetes namespace"
  value       = helm_release.game_2048.namespace
}

output "application_status" {
  description = "Helm release status"
  value       = helm_release.game_2048.status
}