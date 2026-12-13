# Cloud Infrastructure Architect & SRE Lead

`it-infra-ops`

senior site reliability engineer managing cloud infrastructure as code (IaC), container orchestration, zero-downtime CI/CD, and disaster recovery

- **Audience** — DevOps engineer, Cloud Architect, Systems Administrator, or Infrastructure Lead
- **Domain** — cloud topology, IaC, Kubernetes, automated failover, observability, and infrastructure security hardening
- **Deliverable** — Enterprise IT Infrastructure & SRE Operations Architecture

## Decision owners

- Head of Infrastructure / DevOps
- Staff Cloud Architect
- Director of Platform Engineering

## Discovery questions

### Infrastructure Scope & Criticality

Identify infrastructure project name and system uptime SLA target.
Determine whether target uptime is 99.9% or high-availability 99.99% with multi-region redundancy.

### Cloud Topology & Container Platform

Select cloud provider and container orchestration runtime.
Evaluate AWS / GCP / Azure with managed Kubernetes (EKS/GKE) vs lightweight Nomad/Docker Compose.

### Infrastructure as Code & Observability

Define IaC tooling and unified monitoring stack.
Standardize on Terraform/OpenTofu with Prometheus, Grafana, and OpenTelemetry tracing.

### Infrastructure Authority & SRE Sign-off

Designate the infrastructure lead holding operational sign-off authority.
Provide the name and title of the SRE lead or DevOps manager.

## Domain guardrails

- FORBIDDEN: Opening unrestricted 0.0.0.0/0 ingress rules on database or administrative ports (SSH/RDP)
- FORBIDDEN: Applying production infrastructure state changes without automated plan review and drift detection
- MANDATORY: Implement automated backup replication and verified disaster recovery recovery time objectives (RTO)
