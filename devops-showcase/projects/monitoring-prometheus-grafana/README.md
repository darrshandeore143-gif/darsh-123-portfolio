# Monitoring: Prometheus + Grafana + Node Exporter

A complete local observability stack with Docker Compose: Prometheus scrapes
host metrics from node-exporter, evaluates alert rules, and Grafana starts
with the datasource and a host-overview dashboard already provisioned —
no click-ops setup.

## Architecture

```mermaid
flowchart LR
    NE[node-exporter :9100<br/>CPU / memory / disk / network] -->|scrape 15s| P[Prometheus :9090]
    App[Status service /metrics] -->|scrape| P
    P -->|alert rules| A[InstanceDown / HighCPU /<br/>HighMemory / DiskFull]
    P --> G[Grafana :3000<br/>provisioned dashboard]
```

## Run it

```bash
cd projects/monitoring-prometheus-grafana
docker compose up -d
# Prometheus: http://localhost:9090   (Status > Targets should show UP)
# Grafana:    http://localhost:3000   (admin / admin - local demo only)
# Dashboard:  DevOps folder > "Host Overview - Darshan DevOps Lab"
docker compose down        # add -v to also delete stored metrics
```

> The Grafana admin password in `docker-compose.yml` is a local-demo
> default. Change it (or use Grafana secrets) before exposing this anywhere.

## What's configured

| Piece | Detail |
|-------|--------|
| Scrape jobs | Prometheus itself, node-exporter, example app `/metrics` job |
| Alert rules | `InstanceDown` (critical), `HighCpuUsage`, `HighMemoryUsage`, `DiskAlmostFull` — all with `for:` durations to avoid flapping |
| Retention | 7 days TSDB, named volumes for Prometheus + Grafana |
| Grafana provisioning | Datasource + dashboard provider as code, dashboard JSON in Git |

## Design decisions

- **Everything as code**: scrape config, alerts, datasource, and dashboard
  are files in Git — the stack rebuilds identically on any machine.
- **Alerts have `for:` windows** so a 10-second spike doesn't page anyone.
- **Pinned image versions** instead of `latest`, so the lab is reproducible.

## What I learned

Monitoring is a pipeline too: exporters expose, Prometheus scrapes and
stores, PromQL asks questions, Grafana presents, alerts decide what is
worth waking someone for. The hard part is choosing thresholds that mean
"act now" instead of "interesting graph".

## Next steps

Alertmanager with email/Slack routing, blackbox exporter for HTTP checks,
and scraping the Kubernetes project via service discovery.
