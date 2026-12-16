# Darshan Deore — Cloud / DevOps / SRE Portfolio

[![CI](https://github.com/darrshandeore143-gif/darsh-123-portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/darrshandeore143-gif/darsh-123-portfolio/actions/workflows/ci.yml)
![AWS](https://img.shields.io/badge/AWS-EC2%20%7C%20S3%20%7C%20VPC%20%7C%20IAM%20%7C%20Lambda-FF9900?logo=amazonaws&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Bash-FCC624?logo=linux&logoColor=black)

Hi, I'm **Darshan Deore**, a Cloud Support Engineer (Intern) at **Genie US Tech**
(Dec 2025 – present) based in **Pune, India**, actively building toward
**Cloud Engineer / DevOps Engineer / SRE** roles. I work hands-on with AWS
(EC2, VPC, IAM, S3, CloudWatch, Lambda), Linux administration, and I am
training in Docker, Kubernetes, Terraform, Jenkins/CI-CD, Ansible, and
Prometheus/Grafana.

This repository is a **working DevOps showcase**: every project below is real,
runnable code with architecture notes, run instructions, and honest notes on
what I learned. No fake metrics, no screenshots of other people's work.

🌐 Portfolio: https://darrshandeore143-gif.github.io/darsh-123-portfolio/
💼 LinkedIn: https://www.linkedin.com/in/darshan-deore-409163436
📧 Email: darrshandeore143@gmail.com

---

## 🚀 Projects

| # | Project | What it shows | Stack |
|---|---------|---------------|-------|
| 1 | [Terraform AWS VPC + EC2](projects/terraform-aws-vpc-ec2/) | Production-style VPC with public/private subnets, NAT, security groups, EC2 web server — fully as code | Terraform, AWS VPC/EC2 |
| 2 | [Docker + Kubernetes App](projects/docker-kubernetes-app/) | Containerised Python service with health checks, Compose for local dev, full K8s manifests (Deployment, Service, Ingress, ConfigMap, HPA) | Docker, Kubernetes, Python |
| 3 | [CI/CD: GitHub Actions + Jenkins](projects/cicd-github-actions-jenkins/) | Same pipeline implemented two ways: build → test → Docker image → deploy stages | GitHub Actions, Jenkins, Docker |
| 4 | [Monitoring: Prometheus + Grafana](projects/monitoring-prometheus-grafana/) | Metrics stack with node-exporter, alert rules, provisioned Grafana dashboard | Prometheus, Grafana, Compose |
| 5 | [Linux & Bash Automation](projects/linux-bash-automation/) | Log analyser, backup rotation, and service health-check scripts with tests | Bash, Linux |
| 6 | [AWS Serverless WebSocket Chat](https://github.com/darrshandeore143-gif/darsh-123-portfolio/tree/main/projects/aws-websocket-chat) | Real-time chat on API Gateway WebSockets + Lambda + DynamoDB + S3, deployed and verified live, then torn down to protect credits (redeployable from CloudFormation) | AWS Lambda, API Gateway, DynamoDB, CloudFormation |

## 🧭 How I work

```mermaid
flowchart LR
    A[Code] --> B[CI: build + test]
    B --> C[Docker image]
    C --> D[Terraform / Kubernetes deploy]
    D --> E[Prometheus + Grafana monitoring]
    E --> F[Alerts + logs]
    F --> A
```

- **Infrastructure as Code first** — if I click it twice, I script it.
- **Least privilege** — IAM roles and security groups scoped to what's needed.
- **Cost aware** — I tore down my own AWS project after verifying it, rather
  than letting credits drain. I can redeploy it from the template anytime.
- **Honest status** — training skills are labelled as training; internship
  work is labelled as internship work.

## 🛠️ Skills

**Cloud (hands-on):** AWS EC2 · VPC · IAM · S3 · CloudWatch · Lambda ·
API Gateway · DynamoDB · CloudFront · RDS basics
**DevOps (training + projects):** Docker · Kubernetes · Terraform · Jenkins ·
GitHub Actions · Ansible · CI/CD pipelines
**Systems:** Linux administration · Bash scripting · Nginx · Git/GitHub
**Monitoring:** Prometheus · Grafana · CloudWatch alarms/logs

## 🎓 Background

- **Cloud Support Engineer (Intern), Genie US Tech** — Dec 2025 – present.
  Linux on EC2, VPC networking, Nginx, CloudWatch monitoring.
- **B.E. Computer Engineering, MET BKC IOE Nashik.**
- **DevOps with AWS training, IT Vedant** — Docker, Jenkins, Kubernetes,
  Terraform, Ansible, monitoring & logging modules.
- AWS Certified Cloud Practitioner (CLF-C02) exam preparation in progress.

## 🗺️ Roadmap

- [ ] Deploy the Kubernetes project to a managed cluster (EKS) with Helm
- [ ] Add Ansible playbooks for EC2 configuration management
- [ ] Terraform remote state (S3 + DynamoDB locking) + modules
- [ ] AWS Certified Cloud Practitioner certification
- [ ] Log aggregation with Loki/ELK alongside Prometheus

## 📬 Contact

Open to **Cloud Engineer / Junior DevOps / SRE** opportunities in
**Pune, Mumbai, or Remote (India)**. Immediate joiner.

- Portfolio: https://darrshandeore143-gif.github.io/darsh-123-portfolio/
- LinkedIn: https://www.linkedin.com/in/darshan-deore-409163436
- Email: darrshandeore143@gmail.com

---

*Profile README draft lives in [PROFILE_README.md](PROFILE_README.md) until the
special profile repository is created. This showcase will also move to the
`darshan-portfolio` repository once app access to it is granted.*
