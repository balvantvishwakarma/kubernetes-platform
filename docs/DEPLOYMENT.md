# Deployment Guide

## Prerequisites

- Kubernetes cluster (EKS 1.28+ or AKS 1.28+)
- kubectl 1.28+
- Helm 3.12+
- AWS CLI or Azure CLI

## Pre-Deployment Checklist

- [ ] Cluster provisioned with minimum 3 nodes across AZs
- [ ] kubectl configured with cluster-admin access
- [ ] Helm installed
- [ ] Domain DNS configured (for ingress)
- [ ] S3 bucket created for backups

## Deployment Steps

### 1. Validate Cluster Access

```bash
kubectl cluster-info
kubectl get nodes
```

### 2. Deploy Platform

```bash
./scripts/cluster-setup.sh
```

This script deploys:
- Namespaces
- RBAC configurations
- Network policies (default-deny)
- Pod Security Standards
- NGINX Ingress Controller
- cert-manager
- HPA templates
- Pod Disruption Budgets

### 3. Verify Deployment

```bash
./scripts/health-check.sh
```

### 4. Deploy Applications

```bash
kubectl apply -f examples/microservice-deployment/
```

## Rollback Procedure

```bash
# Rollback ingress controller
helm rollback ingress-nginx

# Rollback cert-manager
helm rollback cert-manager

# Full platform teardown
kubectl delete -f kubernetes/
```
