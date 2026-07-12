# Frequently Asked Questions

## General

**Q: Which Kubernetes versions are supported?**
A: Kubernetes 1.28 and later. Tested on EKS 1.29 and AKS 1.29.

**Q: Can I use this with on-premises clusters?**
A: Yes, but you'll need to adjust storage classes and load balancer configurations.

**Q: Is Istio required?**
A: No. Istio is optional. The platform works with NGINX Ingress alone.

## Security

**Q: How are secrets managed?**
A: Through External Secrets Operator integrating with HashiCorp Vault. No secrets are stored in Git.

**Q: Can I customize Pod Security Standards?**
A: Yes, edit the namespace labels in security/pod-security/restricted.yaml.

## Operations

**Q: How do I add a new namespace?**
A: Add it to kubernetes/namespaces/platform.yaml and reapply.

**Q: How do I update the ingress controller?**
A: Update the chart version in helm/ingress/Chart.yaml and run helm upgrade.

**Q: Where are backups stored?**
A: etcd backups are stored in the S3 bucket specified in scripts/backup.sh.

## Troubleshooting

**Q: Metrics server is not available**
A: Install metrics-server: `kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml`

**Q: cert-manager is not issuing certificates**
A: Check that the ClusterIssuer is configured correctly and DNS resolves to your ingress.
