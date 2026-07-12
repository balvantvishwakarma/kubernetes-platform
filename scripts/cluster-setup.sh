#!/bin/bash
#===============================================================================
# Enterprise Kubernetes Platform - Cluster Setup Script
# Author: Balvant Vishwakarma
# Description: Automates the initial setup of a production Kubernetes cluster
#===============================================================================

set -euo pipefail

# Colors for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly NC='\033[0m'

# Configuration
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly CLUSTER_NAME="${CLUSTER_NAME:-enterprise-platform}"
readonly NAMESPACE="${NAMESPACE:-applications}"

# Logging functions
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Check prerequisites
check_prerequisites() {
    log_info "Checking prerequisites..."

    local tools=("kubectl" "helm")
    for tool in "${tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            log_error "$tool is required but not installed."
            exit 1
        fi
    done

    if ! kubectl cluster-info &> /dev/null; then
        log_error "Cannot connect to Kubernetes cluster."
        exit 1
    fi

    local k8s_version
    k8s_version=$(kubectl version --client -o json | grep -o '"gitVersion":"[^"]*"' | head -1 | cut -d'"' -f4)
    log_info "kubectl version: $k8s_version"
    log_info "All prerequisites met."
}

# Deploy namespaces
deploy_namespaces() {
    log_info "Deploying namespaces..."
    kubectl apply -f "${SCRIPT_DIR}/../kubernetes/namespaces/"
    log_info "Namespaces deployed successfully."
}

# Deploy RBAC
deploy_rbac() {
    log_info "Deploying RBAC configurations..."
    kubectl apply -f "${SCRIPT_DIR}/../kubernetes/rbac/"
    log_info "RBAC deployed successfully."
}

# Deploy network policies
deploy_network_policies() {
    log_info "Deploying network policies (default-deny)..."
    kubectl apply -f "${SCRIPT_DIR}/../kubernetes/network-policies/"
    log_info "Network policies deployed successfully."
}

# Deploy Pod Security Standards
deploy_pod_security() {
    log_info "Applying Pod Security Standards..."
    kubectl label --overwrite ns applications \
        pod-security.kubernetes.io/enforce=restricted \
        pod-security.kubernetes.io/audit=restricted \
        pod-security.kubernetes.io/warn=restricted
    log_info "Pod Security Standards applied."
}

# Deploy ingress controller
deploy_ingress() {
    log_info "Deploying NGINX Ingress Controller..."
    helm upgrade --install ingress-nginx "${SCRIPT_DIR}/../helm/ingress/" \
        --namespace ingress-nginx \
        --create-namespace \
        --wait \
        --timeout 300s
    log_info "Ingress Controller deployed successfully."
}

# Deploy cert-manager
deploy_cert_manager() {
    log_info "Deploying cert-manager..."
    helm upgrade --install cert-manager "${SCRIPT_DIR}/../helm/security/cert-manager/" \
        --namespace cert-manager \
        --create-namespace \
        --set installCRDs=true \
        --wait \
        --timeout 300s
    log_info "cert-manager deployed successfully."
}

# Deploy HPA templates
deploy_hpa() {
    log_info "Deploying HPA configurations..."
    kubectl apply -f "${SCRIPT_DIR}/../kubernetes/hpa/"
    log_info "HPA configurations deployed."
}

# Deploy PDBs
deploy_pdbs() {
    log_info "Deploying Pod Disruption Budgets..."
    kubectl apply -f "${SCRIPT_DIR}/../kubernetes/pdb/"
    log_info "PDBs deployed successfully."
}

# Verify deployment
verify_deployment() {
    log_info "Verifying deployment..."

    echo "=== Namespaces ==="
    kubectl get namespaces -l app.kubernetes.io/part-of=platform

    echo "=== Pods ==="
    kubectl get pods -n ingress-nginx
    kubectl get pods -n cert-manager

    echo "=== Network Policies ==="
    kubectl get networkpolicies --all-namespaces

    log_info "Deployment verification complete."
}

# Main execution
main() {
    log_info "Starting Enterprise Kubernetes Platform setup..."
    log_info "Cluster: ${CLUSTER_NAME}"

    check_prerequisites
    deploy_namespaces
    deploy_rbac
    deploy_network_policies
    deploy_pod_security
    deploy_ingress
    deploy_cert_manager
    deploy_hpa
    deploy_pdbs
    verify_deployment

    log_info "Setup complete! Platform is ready for applications."
}

# Handle script interruption
trap 'log_error "Setup interrupted"; exit 1' INT TERM

main "$@"
