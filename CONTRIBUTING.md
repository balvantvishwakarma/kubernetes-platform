# Contributing to Enterprise Kubernetes Platform

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Development Workflow

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests (`make test`)
5. Commit using [Conventional Commits](https://www.conventionalcommits.org/)
6. Push to your fork
7. Open a Pull Request

## Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`

## Pull Request Process

1. Update documentation for any changed functionality
2. Ensure all tests pass
3. Update CHANGELOG.md following Keep a Changelog format
4. Request review from CODEOWNERS
5. Squash commits before merging

## Testing

- Validate Kubernetes manifests: `kubectl apply --dry-run=client -f kubernetes/`
- Validate Helm charts: `helm lint helm/`
- Run integration tests: `make test-integration`

## Questions?

Open an issue or contact balwantvishwakarma302@gmail.com
