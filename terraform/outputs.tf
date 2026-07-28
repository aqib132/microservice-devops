output "namespace" {
  value = kubernetes_namespace.microservice.metadata[0].name
}