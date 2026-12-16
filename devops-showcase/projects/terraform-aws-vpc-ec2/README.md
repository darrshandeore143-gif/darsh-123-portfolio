# Terraform: AWS VPC + EC2 Web Server

Production-style AWS networking built entirely with Terraform: a VPC with
public and private subnets across two Availability Zones, an Internet
Gateway, a NAT Gateway for private-subnet egress, least-privilege security
groups, and an EC2 web server bootstrapped with `user_data`.

## Architecture

```mermaid
flowchart TB
    Internet((Internet)) --> IGW[Internet Gateway]
    subgraph VPC["VPC 10.0.0.0/16"]
        subgraph AZ1["AZ-a"]
            PUB1[Public subnet 10.0.1.0/24<br/>EC2 web server + NAT GW]
            PRIV1[Private subnet 10.0.11.0/24]
        end
        subgraph AZ2["AZ-b"]
            PUB2[Public subnet 10.0.2.0/24]
            PRIV2[Private subnet 10.0.12.0/24]
        end
    end
    IGW --> PUB1
    IGW --> PUB2
    PRIV1 -->|default route| PUB1
    PRIV2 -->|default route| PUB1
```

## What it creates

- VPC with DNS hostnames enabled
- 2 public + 2 private subnets (one pair per AZ)
- Internet Gateway + public route table
- NAT Gateway + Elastic IP + private route table
- Security group: HTTP (80) from anywhere, SSH (22) **only** from your IP
  (`allowed_ssh_cidr`), all egress
- EC2 instance (Amazon Linux 2023, latest AMI via data source) serving a
  status page with Nginx, IMDSv2 enforced, encrypted root volume

## Run it

Prerequisites: Terraform >= 1.5, AWS credentials configured
(`aws configure` or environment variables). **This creates billable
resources** (NAT Gateway + EC2). Destroy when done.

```bash
cd projects/terraform-aws-vpc-ec2
cp terraform.tfvars.example terraform.tfvars   # edit region / SSH CIDR
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply        # review the plan before confirming
terraform output       # web_server_public_ip / url
terraform destroy      # IMPORTANT: avoid ongoing charges
```

## Design decisions

- **SSH locked to one CIDR** instead of `0.0.0.0/0` — the most common
  beginner mistake in VPC tutorials.
- **Private subnets route through NAT**, so future app/DB tiers get outbound
  patching access without inbound exposure.
- **AMI from a data source**, not a hard-coded ID that rots per region.
- **IMDSv2 required** (`http_tokens = "required"`) and encrypted EBS by default.
- Variables with validation, outputs for every ID a next step would need.

## What I learned

Route tables are where VPCs actually succeed or fail — a subnet is only
"public" because of its route to the IGW. Writing this as code (instead of
console clicks) made the dependency graph visible: NAT needs the IGW, the
private route needs the NAT, and Terraform orders it all for you.

## Next steps

Remote state in S3 with DynamoDB locking, split into modules
(`network`, `compute`), and an ALB + Auto Scaling Group in front of the EC2.
