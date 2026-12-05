# AWS Hybrid 3-Tier Enterprise Blueprint

![CI Status](https://github.com/pythondub/aws-hybrid-3tier-enterprise-blueprint/actions/workflows/ci.yml/badge.svg)
![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![AWS Region](https://img.shields.io/badge/AWS-eu--south--1%20(Milan)-FF9900?logo=amazonaws)

Modular, production-grade **Terraform Infrastructure as Code (IaC)** reference architecture designed according to the **AWS Well-Architected Framework**. Built as a reusable migration and integration blueprint for B2B manufacturing and distribution enterprises connecting on-premise ERP/WMS systems to AWS.

---

## Business Case & Migration Context

Mid-market manufacturing and B2B distribution businesses frequently operate legacy on-premise ERP/WMS systems that suffer from single points of failure, manual scaling bottlenecks during peak order seasons, and high capital expenditure (CapEx) for hardware refresh cycles.

This blueprint resolves those operational constraints using a **Hybrid Re-platforming** strategy:
1. **Customer-facing & Core Workload Modernization:** Deploys a Multi-AZ, auto-scaling web/application tier and managed PostgreSQL database in **Milan (`eu-south-1`)** to meet Italian data residency and low-latency requirements.
2. **Low-Risk Hybrid Integration:** Establishes an encrypted, redundant **AWS Site-to-Site VPN (IPsec IKEv2 / AES-256 / BGP)** back to the existing on-premise ERP network so inventory and order pipelines remain uninterrupted during phased migration.
3. **FinOps Control by Design:** Exposes environment-level cost toggles (`single_nat_gateway`), uses **Graviton (`db.t4g`)** RDS instances, S3 lifecycle tiering, and S3 Gateway VPC Endpoints to eliminate unnecessary NAT Gateway data processing charges.

---

## Architecture Diagram

```mermaid
flowchart TB
    Users([B2B Customers & Distributors]) -->|HTTPS 443| R53["Amazon Route 53<br/>Alias + HTTPS Health Check"]
    R53 --> IGW[Internet Gateway]

    subgraph AWS ["AWS Cloud - eu-south-1 (Milan) - VPC 10.20.0.0/16"]
        subgraph Public ["Public Subnets (AZ-a / AZ-b)"]
            ALB["Application Load Balancer<br/>TLS 1.3 - Drop Invalid Headers"]
            NAT["NAT Gateways<br/>FinOps Toggle: 1 or 2"]
        end

        subgraph PrivateApp ["Private App Subnets (AZ-a / AZ-b)"]
            ASG["EC2 Auto Scaling Group<br/>Amazon Linux 2023 - IMDSv2 - Zero SSH"]
            VPCE["VPC Endpoints<br/>SSM Interface + S3 Gateway"]
        end

        subgraph IsolatedDB ["Isolated DB Subnets (AZ-a / AZ-b)"]
            RDS[("Amazon RDS PostgreSQL 16<br/>Multi-AZ - KMS - Secrets Manager")]
        end

        S3Assets[("S3 App Assets<br/>KMS CMK + Versioning")]
        S3Logs[("S3 Access Logs<br/>ALB + S3 Audit")]
        KMS[AWS KMS CMK<br/>Annual Key Rotation]
        VGW[Virtual Private Gateway<br/>BGP Route Propagation]
    end

    subgraph OnPrem ["Customer On-Premise DC (192.168.100.0/24)"]
        CGW[Customer Gateway<br/>BGP ASN 65000]
        ERP[(Legacy On-Prem ERP / WMS)]
    end

    IGW --> ALB
    ALB -->|HTTP 8080| ASG
    ASG -->|PostgreSQL 5432 TLS| RDS
    ASG -.->|Private Link| VPCE
    VPCE -.-> S3Assets
    ALB -.->|Audit Logs| S3Logs
    ASG -->|HTTPS 443 via VPN| VGW
    VGW <-->|IPsec IKEv2 AES-256| CGW
    CGW --- ERP
    KMS -.->|Encrypts| RDS
    KMS -.->|Encrypts| S3Assets
    KMS -.->|Encrypts| ASG
```

---

## AWS Well-Architected Framework Alignment

| Pillar | Implemented Controls in This Blueprint |
| :--- | :--- |
| **Security (Zero Trust)** | Zero SSH ports / zero bastion hosts (keyless **SSM Session Manager** via private VPC Endpoints); **IMDSv2** enforced (`http_tokens = required`); strict tier-to-tier Security Groups with zero `0.0.0.0/0` app egress; **KMS CMK** encryption at rest (RDS, EBS, S3, CloudWatch Logs); **RDS Secrets Manager** automated password management; `rds.force_ssl = 1`; restricted VPC default Security Group. |
| **Reliability** | Multi-AZ deployment across 2 Availability Zones (`eu-south-1a`, `eu-south-1b`); **RDS Multi-AZ** with 14-day automated backups and deletion protection; **EC2 Auto Scaling Group** with ELB health checks and rolling Instance Refresh; **Route 53** HTTPS health check monitoring; dual-tunnel **Site-to-Site VPN** with dynamic BGP routing. |
| **Operational Excellence** | Modular Terraform architecture (`network_hybrid`, `data_rds_s3`, `compute_alb`, `dns_route53`); automated **GitHub Actions CI** running `terraform fmt`, `terraform validate`, **TFLint**, and **Checkov** on every commit; centralized **VPC Flow Logs**, VPN tunnel logs, ALB access logs, and RDS Enhanced Monitoring. |
| **Cost Optimization (FinOps)** | Configurable `single_nat_gateway` variable for non-prod cost reduction; **S3 Gateway Endpoint** avoiding NAT data-processing fees; **gp3** EBS/RDS volumes and ARM **Graviton (`db.t4g`)** DB class; automated S3 lifecycle transitions (`GLACIER_IR`) and expiration rules. |
| **Performance Efficiency** | CPU Target Tracking Auto Scaling policy (65% threshold); `gp3` storage decoupling IOPS from capacity; **RDS Performance Insights** enabled for query bottleneck analysis. |

---

## Repository Structure

```text
.
├── .github/workflows/ci.yml   # Automated CI: fmt, validate, tflint, checkov
├── .tflint.hcl                # TFLint AWS & Terraform recommended ruleset
├── .checkov.yaml              # Checkov IaC security policy configuration
├── versions.tf                # Terraform >= 1.9, AWS provider ~> 5.70, S3 native locking example
├── variables.tf               # Input variables with validation rules
├── kms.tf                     # Centralized Customer Managed KMS key & policy
├── main.tf                    # Root module orchestration (clean acyclic DAG)
├── outputs.tf                 # Key infrastructure outputs
└── modules/
    ├── network_hybrid/        # VPC, 3-tier subnets, IGW/NAT, Site-to-Site VPN, Flow Logs, SGs, VPC Endpoints
    ├── data_rds_s3/           # RDS PostgreSQL 16 Multi-AZ, S3 Assets & Access Logs buckets
    ├── compute_alb/           # ALB (TLS 1.3), Target Group, Launch Template (IMDSv2/SSM), ASG
    └── dns_route53/           # Route 53 Hosted Zone, Alias A record, HTTPS Health Check
```

---

## Local Validation (Zero AWS Cost)

This blueprint is engineered for automated static validation without requiring live AWS credentials or incurring infrastructure charges:

```bash
# 1. Format check
terraform fmt -check -recursive

# 2. Initialize providers locally without remote state
terraform init -backend=false

# 3. Validate syntax, module wiring, and DAG integrity
terraform validate

# 4. Run TFLint (requires tflint installed)
tflint --init && tflint --recursive

# 5. Run Checkov security scan (requires checkov installed)
checkov -d . --framework terraform --config-file .checkov.yaml
```
