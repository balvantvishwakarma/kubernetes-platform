# Monitoring Documentation

## Overview

The platform integrates with the [Enterprise Monitoring Stack](https://github.com/balvantvishwakarma/enterprise-monitoring-stack) for comprehensive observability.

## Metrics Collection

### Control Plane Metrics
- API Server request rates and latency
- etcd transaction duration
- Scheduler performance
- Controller manager health

### Application Metrics
- HTTP request rate, latency, errors
- Container CPU and memory usage
- JVM metrics (for Java applications)
- Custom business metrics

### Infrastructure Metrics
- Node CPU, memory, disk, network
- Persistent volume usage
- Ingress controller performance

## Alerting Rules

See [monitoring/alerts/platform-alerts.yaml](../monitoring/alerts/platform-alerts.yaml) for complete alerting rules.

Key alerts:
- NodeNotReady
- PodCrashLooping
- HighMemoryUsage
- CertificateExpiringSoon

## Dashboards

Import dashboards from the monitoring stack:
- Kubernetes Cluster Overview
- NGINX Ingress Metrics
- Application Performance
- Cost Optimization

## Log Aggregation

Structured JSON logging is recommended. Logs are collected by Fluentd/Fluent Bit and forwarded to Loki.
