# Enterprise Kubernetes Platform

<p align="center">
  <img src="https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white" alt="Kubernetes"/>
  <img src="https://img.shields.io/badge/Helm-0F1689?style=for-the-badge&logo=helm&logoColor=white" alt="Helm"/>
  <img src="https://img.shields.io/badge/AWS-EKS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white" alt="AWS EKS"/>
  <img src="https://img.shields.io/badge/Azure-AKS-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" alt="Azure AKS"/>
  <img src="https://img.shields.io/badge/Istio-466BB0?style=for-the-badge&logo=istio&logoColor=white" alt="Istio"/>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache%202.0-blue.svg?style=flat-square" alt="License"/></a>
  <a href="https://github.com/balvantvishwakarma/enterprise-kubernetes-platform/releases"><img src="https://img.shields.io/github/v/release/balvantvishwakarma/enterprise-kubernetes-platform?style=flat-square" alt="Release"/></a>
  <img src="https://img.shields.io/badge/Status-Production%20Ready-success?style=flat-square" alt="Status"/>
  <img src="https://img.shields.io/badge/Kubernetes-%3E%3D1.28-blue?style=flat-square&logo=kubernetes" alt="K8s Version"/>
</p>

> **Production-grade Kubernetes platform** for multi-cloud enterprise deployments. Features automated cluster provisioning, GitOps-based application delivery, service mesh integration, autoscaling, RBAC, network policies, and comprehensive monitoring.

---

## Architecture

```mermaid
graph TB
    subgraph "Cloud Providers"
        AWS[AWS EKS]
        AZ[Azure AKS]
    end

    subgraph "Control Plane"
        API[Kubernetes API Server]
        ETCD[etcd Cluster]
        SCHED[Scheduler]
        CM[Controller Manager]
    end

    subgraph "Platform Services"
        ING[NGINX Ingress Controller]
        IST[Istio Service Mesh]
        CERT[Cert-Manager]
        EXT[External-DNS]
    end

    subgraph "Security Layer"
        RBAC[RBAC Policies]
        NP[Network Policies]
        PSP[Pod Security Standards]
        VAULT[HashiCorp Vault]
    end

    subgraph "Operations"
        HPA[HPA/VPA Autoscaling]
        PDB[Pod Disruption Budgets]
        MON[Prometheus/Grafana]
        LOG[Loki/Fluentd]
    end

    AWS --> API
    AZ --> API
    API --> ING
    API --> IST
    ING --> RBAC
    IST --> NP
    API --> HPA
    API --> PDB
    API --> MON
```

## Features

- **Multi-Cloud Support:** AWS EKS and Azure AKS deployment templates
- **Helm Charts:** Production-ready Helm charts for platform services
- **Ingress & Service Mesh:** NGINX Ingress + Istio with mTLS
- **Autoscaling:** HPA, VPA, and Cluster Autoscaler configurations
- **Security:** RBAC, Network Policies, Pod Security Standards, Vault integration
- **Storage:** Storage Classes for EBS, Azure Disk, and NFS
- **Monitoring:** Prometheus ServiceMonitor integration
- **GitOps-Ready:** Structured for ArgoCD/Flux CD deployment

## Quick Start

### Prerequisites

- Kubernetes cluster (EKS >= 1.28 or AKS >= 1.28)
- Helm 3.12+
- kubectl configured
- AWS CLI or Azure CLI (for cloud resources)

### Deploy the Platform

```bash
# Clone the repository
git clone https://github.com/balvantvishwakarma/enterprise-kubernetes-platform.git
cd enterprise-kubernetes-platform

# Deploy namespace structure
kubectl apply -f kubernetes/namespaces/

# Deploy RBAC
kubectl apply -f kubernetes/rbac/

# Deploy platform services via Helm
helm upgrade --install ingress-nginx helm/ingress/ \
  --namespace ingress-nginx --create-namespace

helm upgrade --install cert-manager helm/security/cert-manager/ \
  --namespace cert-manager --create-namespace

# Deploy network policies
kubectl apply -f kubernetes/network-policies/

# Deploy HPA configurations
kubectl apply -f kubernetes/hpa/
```

## Repository Structure

```
.
├── .github/
│   ├── workflows/          # CI/CD pipelines
│   ├── ISSUE_TEMPLATE/     # Issue templates
│   └── PULL_REQUEST_TEMPLATE.md
├── helm/
│   ├── base-services/      # Core platform Helm charts
│   ├── ingress/            # Ingress controller configs
│   ├── monitoring/         # Monitoring stack integration
│   ├── security/           # Security-related charts
│   └── storage/            # Storage class definitions
├── kubernetes/
│   ├── namespaces/         # Namespace definitions
│   ├── network-policies/   # Network policy rules
│   ├── rbac/               # Role-based access control
│   ├── hpa/                # Horizontal Pod Autoscaler
│   ├── pdb/                # Pod Disruption Budgets
│   └── secrets/            # Secret management patterns
├── scripts/
│   ├── cluster-setup.sh    # Cluster initialization
│   ├── backup.sh           # etcd backup script
│   └── health-check.sh     # Cluster health checks
├── security/
│   ├── pod-security/       # Pod Security Standards
│   ├── network-policies/   # Detailed network policies
│   └── vault/              # Vault integration
├── monitoring/
│   ├── service-monitors/   # Prometheus ServiceMonitors
│   ├── dashboards/         # Grafana dashboard configs
│   └── alerts/             # AlertManager rules
├── configs/
│   ├── aws/                # AWS-specific configurations
│   └── azure/              # Azure-specific configurations
├── docs/
│   ├── ARCHITECTURE.md
│   ├── DEPLOYMENT.md
│   ├── MONITORING.md
│   ├── SECURITY.md
│   ├── TROUBLESHOOTING.md
│   └── FAQ.md
├── examples/
│   ├── microservice-deployment/
│   └── canary-deployment/
├── tests/
│   └── integration-tests/
├── diagrams/
├── CHANGELOG.md
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── LICENSE
└── README.md
```

## Documentation

| Document | Description |
|----------|-------------|
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | System architecture and design decisions |
| [DEPLOYMENT.md](docs/DEPLOYMENT.md) | Detailed deployment procedures |
| [MONITORING.md](docs/MONITORING.md) | Observability setup and dashboards |
| [SECURITY.md](docs/SECURITY.md) | Security policies and configurations |
| [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | Common issues and solutions |
| [FAQ.md](docs/FAQ.md) | Frequently asked questions |

## Related Repositories

- [terraform-aws-azure-infra](https://github.com/balvantvishwakarma/terraform-aws-azure-infra) — Infrastructure provisioning for this platform
- [docker-enterprise-platform](https://github.com/balvantvishwakarma/docker-enterprise-platform) — Container images deployed on this platform
- [enterprise-monitoring-stack](https://github.com/balvantvishwakarma/enterprise-monitoring-stack) — Monitoring stack that observes this platform
- [github-actions-cicd](https://github.com/balvantvishwakarma/github-actions-cicd) — CI/CD pipelines that deploy to this platform

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines.

## License

This project is licensed under the Apache License 2.0 — see [LICENSE](LICENSE) for details.
