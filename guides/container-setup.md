# 🐳 Container Setup

```powershell
winget install Docker.DockerDesktop
winget install Kubernetes.kubectl
winget install Helm.Helm
winget install derailed.k9s
```

## Docker Desktop Config
1. Enable WSL2 backend: Settings → General → Use WSL2
2. Enable Kubernetes: Settings → Kubernetes → Enable Kubernetes
3. Resource limits: Settings → Resources → adjust CPU/Memory

## Quick Reference

```powershell
# Run PostgreSQL
docker run -d --name pg -p 5432:5432 -e POSTGRES_PASSWORD=dev postgres:17

# Run Redis
docker run -d --name redis -p 6379:6379 redis:8-alpine

# Docker Compose
docker compose up -d
docker compose logs -f
docker compose down

# Kubernetes
kubectl get pods
k9s  # Terminal UI for Kubernetes
```
