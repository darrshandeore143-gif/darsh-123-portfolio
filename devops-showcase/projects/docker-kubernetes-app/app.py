"""Tiny status service used for the Docker + Kubernetes project.

Standard library only, so the image stays small and there is nothing to
pip-install. Endpoints:
  GET /         -> service info (JSON)
  GET /healthz  -> liveness probe target
  GET /readyz   -> readiness probe target
  GET /metrics  -> simple Prometheus-style text metrics
"""

import json
import os
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

START_TIME = time.time()
REQUEST_COUNT = 0
APP_NAME = os.environ.get("APP_NAME", "devops-status-service")
APP_VERSION = os.environ.get("APP_VERSION", "1.0.0")
ENVIRONMENT = os.environ.get("ENVIRONMENT", "local")


def health_payload():
    return {
        "status": "ok",
        "app": APP_NAME,
        "version": APP_VERSION,
        "environment": ENVIRONMENT,
        "uptime_seconds": round(time.time() - START_TIME, 1),
        "hostname": os.uname().nodename,
    }


class Handler(BaseHTTPRequestHandler):
    def _send_json(self, payload, status=200):
        body = json.dumps(payload).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):  # noqa: N802 (stdlib naming)
        global REQUEST_COUNT
        REQUEST_COUNT += 1
        if self.path in ("/healthz", "/readyz"):
            self._send_json(health_payload())
        elif self.path == "/metrics":
            body = (
                "# HELP http_requests_total Total HTTP requests served\n"
                "# TYPE http_requests_total counter\n"
                f"http_requests_total {REQUEST_COUNT}\n"
                "# HELP process_uptime_seconds Seconds since process start\n"
                "# TYPE process_uptime_seconds gauge\n"
                f"process_uptime_seconds {time.time() - START_TIME:.1f}\n"
            ).encode()
            self.send_response(200)
            self.send_header("Content-Type", "text/plain; version=0.0.4")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
        elif self.path == "/":
            payload = health_payload()
            payload["message"] = "Built by Darshan Deore - Cloud/DevOps portfolio"
            payload["endpoints"] = ["/", "/healthz", "/readyz", "/metrics"]
            self._send_json(payload)
        else:
            self._send_json({"error": "not found", "path": self.path}, status=404)

    def log_message(self, fmt, *args):  # structured-ish access log
        print(f"{self.address_string()} - {fmt % args}", flush=True)


def main():
    port = int(os.environ.get("PORT", "8080"))
    server = ThreadingHTTPServer(("0.0.0.0", port), Handler)
    print(f"{APP_NAME} v{APP_VERSION} listening on :{port} ({ENVIRONMENT})", flush=True)
    server.serve_forever()


if __name__ == "__main__":
    main()
