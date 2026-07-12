#!/bin/bash
#===============================================================================
# Enterprise Kubernetes Platform - Health Check Script
# Author: Balvant Vishwakarma
# Description: Comprehensive cluster health diagnostics
#===============================================================================

set -euo pipefail

readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly NC='\033[0m'

log_pass() { echo -e "${GREEN}[PASS]${NC} $1"; }
log_fail() { echo -e "${RED}[FAIL]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_info() { echo -e "[INFO] $1"; }

echo "=========================================="
echo "Enterprise K8s Platform - Health Check"
echo "=========================================="
echo ""

# Check cluster connectivity
log_info "Checking cluster connectivity..."
if kubectl cluster-info &>/dev/null; then
    log_pass "Cluster is accessible"
else
    log_fail "Cannot connect to cluster"
    exit 1
fi

# Check node health
echo ""
log_info "Node Status:"
kubectl get nodes -o wide || log_fail "Cannot get node status"

# Check for not-ready nodes
not_ready=$(kubectl get nodes --no-headers | awk '$2 != "Ready" {print $1}')
if [[ -z "$not_ready" ]]; then
    log_pass "All nodes are Ready"
else
    log_fail "Not-ready nodes: $not_ready"
fi

# Check pod status across namespaces
echo ""
log_info "Pod Status by Namespace:"
for ns in ingress-nginx cert-manager monitoring applications; do
    pending=$(kubectl get pods -n "$ns" --no-headers 2>/dev/null | grep -c "Pending\|Error\|CrashLoopBackOff" || true)
    total=$(kubectl get pods -n "$ns" --no-headers 2>/dev/null | wc -l || true)
    if [[ "$pending" -eq 0 && "$total" -gt 0 ]]; then
        log_pass "$ns: All $total pods running"
    elif [[ "$total" -eq 0 ]]; then
        log_warn "$ns: No pods found"
    else
        log_fail "$ns: $pending/$total pods not running"
        kubectl get pods -n "$ns" | grep -E "Pending|Error|CrashLoopBackOff" || true
    fi
done

# Check resource utilization
echo ""
log_info "Resource Utilization:"
kubectl top nodes 2>/dev/null || log_warn "Metrics server not available"

# Check certificate status
echo ""
log_info "Certificate Status:"
kubectl get certificates --all-namespaces 2>/dev/null || log_warn "No certificates found"

# Check ingress status
echo ""
log_info "Ingress Status:"
kubectl get ingress --all-namespaces 2>/dev/null || log_warn "No ingress resources found"

# Check events
echo ""
log_info "Warning Events (last 1 hour):"
kubectl get events --all-namespaces --field-selector type=Warning --sort-by='.lastTimestamp' 2>/dev/null | tail -10 || log_warn "No warning events"

echo ""
echo "=========================================="
log_info "Health check complete."
echo "=========================================="
