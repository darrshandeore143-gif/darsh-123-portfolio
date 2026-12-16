FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1
WORKDIR /app
RUN groupadd --system app && useradd --system --gid app --home /app app
COPY app/ ./app/
USER app
CMD ["python", "app/calculator.py"]
