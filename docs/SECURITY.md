# Security Documentation

## Security Policy

This project follows security best practices including:
- Zero-trust network architecture
- Least-privilege RBAC
- Encrypted storage at rest and in transit
- Regular security scanning

## Reporting Vulnerabilities

Please report security vulnerabilities to balwantvishwakarma302@gmail.com.
Do NOT open public issues for security problems.

## Security Controls

### Network Security
- **Default Deny**: All namespaces have default-deny network policies
- **Ingress Isolation**: Only ingress-nginx can reach application pods
- **Monitoring Access**: Prometheus scraping explicitly allowed

### Pod Security
- **Restricted Profile**: Enforced on all application namespaces
- **Non-root containers**: All containers run as non-root
- **Read-only root filesystem**: Prevents runtime modifications
- **Dropped capabilities**: All unnecessary capabilities removed

### RBAC
- **Namespace-scoped roles**: Developers cannot access cluster resources
- **Service accounts**: Dedicated SA per application
- **No cluster-admin for apps**: Applications use minimal required permissions

### Secret Management
- **External Secrets Operator**: Integrates with HashiCorp Vault
- **No secrets in Git**: All sensitive data stored externally
- **Automatic rotation**: Secrets refreshed hourly

## Compliance

This platform helps achieve compliance with:
- CIS Kubernetes Benchmark
- SOC 2 Type II
- ISO 27001
