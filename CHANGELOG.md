# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-07-12

### Added
- Initial release of Enterprise Kubernetes Platform
- AWS EKS and Azure AKS deployment configurations
- Helm charts for NGINX Ingress Controller
- Cert-Manager integration for TLS certificate management
- RBAC configurations for namespace-level access control
- Network Policies for zero-trust network segmentation
- Horizontal Pod Autoscaler templates
- Pod Disruption Budget configurations
- Storage Classes for EBS, Azure Disk, and NFS
- ServiceMonitor integration for Prometheus
- Cluster setup and health check automation scripts
- Comprehensive documentation (Architecture, Deployment, Security, Monitoring, Troubleshooting, FAQ)
- GitHub Actions CI/CD pipeline for Helm chart validation
- Integration tests for Kubernetes manifests

### Security
- Pod Security Standards (Restricted profile) enforcement
- Network policy default-deny posture
- RBAC with least-privilege principle
- Secrets management patterns with external secret operators

[Unreleased]: https://github.com/balvantvishwakarma/enterprise-kubernetes-platform/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/balvantvishwakarma/enterprise-kubernetes-platform/releases/tag/v1.0.0
