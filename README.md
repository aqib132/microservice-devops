# Microservice DevOps Assignment

## Overview

This project demonstrates a complete DevOps workflow for deploying a Python Flask microservice using modern DevOps practices.

The solution includes:

* Python Flask Microservice
* Health Check Endpoint
* Multi-stage Docker Build
* Kubernetes Deployment
* ConfigMap
* Secret
* Readiness & Liveness Probes
* Resource Requests & Limits
* Terraform Infrastructure as Code
* GitHub Actions CI/CD Pipeline

---

# Project Structure

```text
microservice-devops/
│
├── app/
│   ├── app.py
│   ├── requirements.txt
│   ├── Dockerfile
│   └── .dockerignore
│
├── kubernetes/
│   ├── namespace.yaml
│   ├── configmap.yaml
│   ├── secret.yaml
│   ├── deployment.yaml
│   └── service.yaml
│
├── terraform/
│   ├── backend.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── main.tf
│   └── outputs.tf
│
└── .github/
    └── workflows/
        └── ci-cd.yml
```

---

# Technology Stack

* Python 3.12
* Flask
* Gunicorn
* Docker
* Kubernetes
* Minikube
* Terraform
* GitHub Actions

---

# Prerequisites

Install the following tools before running the project.

| Tool           | Version |
| -------------- | ------- |
| Git            | Latest  |
| Python         | 3.12+   |
| Docker Desktop | Latest  |
| Minikube       | Latest  |
| kubectl        | Latest  |
| Terraform      | 1.6+    |

Verify the installation:

```bash
python --version
docker --version
kubectl version --client
minikube version
terraform version
git --version
```

---

# Clone Repository

```bash
git clone <repository-url>

cd microservice-devops
```

---

# Run Application Locally

Navigate to the application directory.

```bash
cd app
```

Create a virtual environment.

Windows

```powershell
python -m venv venv
```

Activate it.

```powershell
venv\Scripts\activate
```

Install dependencies.

```bash
pip install -r requirements.txt
```

Run the application.

```bash
python app.py
```

Application will be available at

```
http://localhost:5000
```

Health endpoint

```
http://localhost:5000/health
```

---

# Docker

## Build Docker Image

From the project root directory run:

```bash
docker build -t microservice:1.0 ./app
```

Verify image.

```bash
docker images
```

Run container.

```bash
docker run -d -p 5000:5000 --name microservice-container microservice:1.0
```

Verify container.

```bash
docker ps
```

Open

```
http://localhost:5000
```

Health endpoint

```
http://localhost:5000/health
```

---

# Push Image to Docker Hub

Login.

```bash
docker login
```

Tag image.

```bash
docker tag microservice:1.0 <dockerhub-username>/microservice-devops:1.0
```

Push image.

```bash
docker push <dockerhub-username>/microservice-devops:1.0
```

---

# Kubernetes Deployment

## Start Minikube

```bash
minikube start --driver=docker
```

Verify cluster.

```bash
kubectl cluster-info
```

---

## Deploy Resources

From the project root.

```bash
kubectl apply -f kubernetes/
```

This creates

* Namespace
* ConfigMap
* Secret
* Deployment
* Service

---

## Verify Deployment

Namespaces

```bash
kubectl get ns
```

Deployments

```bash
kubectl get deployments -n microservice
```

Pods

```bash
kubectl get pods -n microservice
```

Services

```bash
kubectl get svc -n microservice
```

---

## View Logs

```bash
kubectl logs -f deployment/microservice -n microservice
```

---

## Describe Pod

```bash
kubectl describe pod <pod-name> -n microservice
```

---

## Port Forward

```bash
kubectl port-forward service/microservice-service 8080:80 -n microservice
```

Open

```
http://localhost:8080
```

Health endpoint

```
http://localhost:8080/health
```

---

# Terraform

Terraform manages Kubernetes infrastructure.

Navigate to the Terraform directory.

```bash
cd terraform
```

Initialize Terraform.

```bash
terraform init
```

Format configuration.

```bash
terraform fmt
```

Validate configuration.

```bash
terraform validate
```

Generate execution plan.

```bash
terraform plan
```

Apply configuration.

```bash
terraform apply
```

If the namespace already exists, import it into Terraform state.

```bash
terraform import kubernetes_namespace.microservice microservice
```

Verify state.

```bash
terraform state list
```

View outputs.

```bash
terraform output
```

---

# GitHub Actions

The CI/CD pipeline automatically performs the following tasks:

* Checkout source code
* Install Python dependencies
* Validate application
* Build Docker image
* Push image to Docker Hub
* Run Terraform format check
* Run Terraform validation
* Validate Kubernetes manifests

Required GitHub Secrets

```
DOCKER_USERNAME
DOCKER_PASSWORD
```

---

# Kubernetes Resources

The deployment includes:

* 2 Replicas
* ConfigMap
* Secret
* Readiness Probe
* Liveness Probe
* Resource Requests
* Resource Limits
* ClusterIP Service

---

# Health Check

Application endpoint

```
GET /
```

Response

```json
{
    "message":"Microservice is running successfully"
}
```

Health endpoint

```
GET /health
```

Response

```json
{
    "status":"healthy",
    "environment":"production"
}
```

---

# Troubleshooting

## ImagePullBackOff

Verify the Docker image exists.

```bash
docker images
```

Verify deployment image.

```bash
kubectl describe pod <pod-name> -n microservice
```

---

## Check Pod Status

```bash
kubectl get pods -n microservice
```

---

## Check Events

```bash
kubectl get events -n microservice
```

---

## Check Deployment

```bash
kubectl describe deployment microservice -n microservice
```

---

## Restart Deployment

```bash
kubectl rollout restart deployment microservice -n microservice
```

---

# Cleanup

Delete Kubernetes resources.

```bash
kubectl delete -f kubernetes/
```

Destroy Terraform resources.

```bash
cd terraform

terraform destroy
```

Remove Docker container.

```bash
docker rm -f microservice-container
```

Remove Docker image.

```bash
docker rmi microservice:1.0
```

Stop Minikube.

```bash
minikube stop
```

Delete Minikube cluster.

```bash
minikube delete
```

---

# Assignment Checklist

* ✔ Python Flask Microservice
* ✔ `/health` Endpoint
* ✔ Multi-stage Docker Build
* ✔ Docker Image Published
* ✔ Kubernetes Deployment
* ✔ ConfigMap
* ✔ Secret
* ✔ Readiness Probe
* ✔ Liveness Probe
* ✔ Resource Requests
* ✔ Resource Limits
* ✔ Service
* ✔ Terraform
* ✔ GitHub Actions CI/CD

---

# Author

**Aqib Javaid**

Senior DevOps / Cloud Engineer

AWS • Azure • Kubernetes • Terraform • Docker • CI/CD
