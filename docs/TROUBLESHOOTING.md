# Troubleshooting Guide

## Common Issues

### Ingress Not Working

**Symptoms**: 404 errors, connection refused

```bash
# Check ingress controller pods
kubectl get pods -n ingress-nginx

# Check ingress resource
kubectl get ingress -n applications
kubectl describe ingress <name> -n applications

# Check controller logs
kubectl logs -n ingress-nginx -l app.kubernetes.io/name=ingress-nginx

# Verify service endpoints
kubectl get endpoints -n applications
```

### Certificate Not Issued

**Symptoms**: TLS handshake errors, cert-manager challenges pending

```bash
# Check cert-manager pods
kubectl get pods -n cert-manager

# Check Certificate resource
kubectl get certificates --all-namespaces
kubectl describe certificate <name> -n <namespace>

# Check challenges
kubectl get challenges --all-namespaces
kubectl describe challenge <name>

# Check cert-manager logs
kubectl logs -n cert-manager -l app.kubernetes.io/name=cert-manager
```

### Pod Security Policy Violations

**Symptoms**: Pods stuck in Pending, admission errors

```bash
# Check Pod Security Standard warnings
kubectl get events --field-selector reason=FailedAdmission

# Check namespace labels
kubectl get ns <namespace> --show-labels

# Fix: Update namespace labels or pod security context
```

### HPA Not Scaling

**Symptoms**: Pods under load but no scaling

```bash
# Check HPA status
kubectl get hpa -n applications
kubectl describe hpa <name> -n applications

# Verify metrics server
kubectl top nodes
kubectl top pods -n applications

# Check metrics API
kubectl get --raw /apis/metrics.k8s.io/
```

## Emergency Procedures

### Complete Platform Recovery

```bash
# 1. Backup current state
kubectl get all --all-namespaces -o yaml > platform-backup.yaml

# 2. Re-deploy core components
./scripts/cluster-setup.sh

# 3. Restore applications
kubectl apply -f platform-backup.yaml
```

## Support

For issues not covered here, please open a GitHub issue or contact balwantvishwakarma302@gmail.com
