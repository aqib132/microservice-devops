variable "namespace" {
  description = "Application namespace"
  type        = string
  default     = "microservice"
}

variable "replicas" {
  description = "Number of replicas"
  type        = number
  default     = 2
}