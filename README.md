# Darshan Deore — Cloud & DevOps Portfolio

[![CI](https://github.com/darrshandeore143-gif/darsh-123-portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/darrshandeore143-gif/darsh-123-portfolio/actions/workflows/ci.yml)

Cloud Support Engineer (Intern) at **Genie US Tech** · Pune, India ·
building toward Cloud / DevOps / SRE roles.

🌐 Live portfolio: https://darrshandeore143-gif.github.io/darsh-123-portfolio/
💼 LinkedIn: https://www.linkedin.com/in/darshan-deore-409163436
📧 darrshandeore143@gmail.com

## 🚀 DevOps Showcase

**[devops-showcase/](devops-showcase/README.md)** — five runnable projects
with architecture diagrams, tests, and CI:

1. [Terraform AWS VPC + EC2](devops-showcase/projects/terraform-aws-vpc-ec2/)
2. [Docker + Kubernetes app](devops-showcase/projects/docker-kubernetes-app/)
3. [CI/CD: GitHub Actions + Jenkins](devops-showcase/projects/cicd-github-actions-jenkins/)
4. [Prometheus + Grafana monitoring](devops-showcase/projects/monitoring-prometheus-grafana/)
5. [Linux & Bash automation](devops-showcase/projects/linux-bash-automation/)

## ☁️ AWS Serverless WebSocket Chat

Real-time group chat on AWS serverless services — API Gateway WebSockets,
four Lambda handlers, a DynamoDB connections table, an S3-hosted chat GUI,
and CloudFormation infrastructure as code. **Deployed and verified live
with two clients in ap-southeast-2 (Sydney), then torn down to protect AWS
credits.** Redeployable anytime from the template:

- **Code & architecture:** [projects/aws-websocket-chat](projects/aws-websocket-chat/README.md)
- **Stack:** AWS Lambda · API Gateway · DynamoDB · S3 · CloudFormation · IAM · Node.js

## Portfolio site files

- `index.html` / `style.css` / `script.js` — responsive portfolio, no build step
- `assets/` — profile photo and resume PDF

Run locally: `python -m http.server 8000`, then open `http://localhost:8000`.
