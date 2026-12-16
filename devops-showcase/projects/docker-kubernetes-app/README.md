# Docker + Kubernetes: Status Service

A small Python (standard-library only) HTTP service taken through the full
container lifecycle: multi-stage Docker image → Docker Compose for local
development → production-style Kubernetes manifests with probes, resource
limits, autoscaling, and Ingress.

## Architecture

```mermaid
flowchart LR
    User((User)) --> Ingress[Kubernetes Ingress]
    Ingress --> Svc[Service :80]
    Svc --> Pod1[Pod: status-service]
    Svc --> Pod2[Pod: status-service]
    HPA[HorizontalPodAutoscaler<br/>2-5 replicas @ 70% CPU] -.scales.-> Pod1
    CM[ConfigMap] -.env.-> Pod1
    Prom[Prometheus] -->|scrape /metrics| Svc
```

Endpoints: `/` info · `/healthz` liveness · `/readyz` readiness ·
`/metrics` Prometheus text format.

## Run locally (Docker)

```bash
cd projects/docker-kubernetes-app
docker build -t devops-status-service:local .
docker run --rm -p 8080:8080 devops-status-service:local
curl localhost:8080/healthz
# or simply:
docker compose up --build
```

No Docker? It is plain Python: `python3 app.py` then
`curl localhost:8080/`. Tests: `python3 -m unittest discover -s tests -v`.

## Deploy to Kubernetes

Works on minikube, kind, k3s, or EKS. Build/push the image to your registry
first (or load it into kind/minikube), update the image name in
`k8s/deployment.yaml`, then:

```bash
kubectl apply -f k8s/
kubectl get pods,svc,ingress,hpa
kubectl port-forward svc/status-service 8080:80
curl localhost:8080/healthz
kubectl delete -f k8s/
```

## What's in the manifests

| File | Purpose |
|------|---------|
| `k8s/configmap.yaml` | App name/version/environment as config, not code |
| `k8s/deployment.yaml` | 2 replicas, rolling update, liveness/readiness probes, CPU/memory requests+limits, non-root security context |
| `k8s/service.yaml` | ClusterIP service, Prometheus scrape annotations |
| `k8s/ingress.yaml` | nginx Ingress routing `/` to the service |
| `k8s/hpa.yaml` | Autoscale 2→5 replicas at 70% CPU |

## Design decisions

- **Multi-stage, slim, non-root image** with a real `HEALTHCHECK`.
- **Probes wired to real endpoints** — liveness and readiness are separate,
  so a slow start doesn't get the pod killed.
- **Requests *and* limits** set, which the HPA needs to compute CPU %.
- Config via ConfigMap/env so the same image runs everywhere.

## What I learned

Kubernetes only autoscale and self-heal well when the app cooperates:
health endpoints, resource requests, and stateless design are the app
developer's half of the contract. Writing the manifests by hand (instead of
only `kubectl create --dry-run`) made that contract concrete.
