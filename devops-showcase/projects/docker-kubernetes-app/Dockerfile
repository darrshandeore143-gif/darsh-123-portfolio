# syntax=docker/dockerfile:1
# Multi-stage build: compile/validate in a build stage, ship a slim runtime.
FROM python:3.12-slim AS build
WORKDIR /build
COPY app.py .
RUN python -m py_compile app.py

FROM python:3.12-slim AS runtime
ENV PYTHONUNBUFFERED=1 \
    PORT=8080 \
    APP_NAME=devops-status-service
WORKDIR /app

# Run as a non-root user.
RUN groupadd --system app && useradd --system --gid app --home /app app
COPY --from=build /build/app.py ./app.py
USER app

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:8080/healthz', timeout=2).status == 200 else 1)"

CMD ["python", "app.py"]
